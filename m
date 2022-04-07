From: "jrsala-auguration" <jrsala-auguration@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Thu, 07 Apr 2022 23:37:13 +0000
Message-ID: <48462.c1092302288@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-1092302288
X-GitHub-Login: jrsala-auguration
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my team we've had a similar issue and I had an idea for a solution to a different but closely related problem: when you know the set of images that need to be built and therefore have a full view of all the packages that are going to make it into Docker images.

With that assumption, it's possible to (attempt to) search for a globally optimal layering that solves many issues at once, rather than merely hoping the layering scheme that was used for one image is going to be of help in another. Maybe this can be yet another layering strategy. I'm not sure it would fit into @adrian-gierakowski's [PR](https://github.com/NixOS/nixpkgs/pull/122608) however, because it likely could not be expressed within the DSL. It's also possible this is overly complex and that @roberth's and @bhpdt's very pragmatic ideas yield better result.

Since my team is slowly moving away from having many Docker images I have not dedicated time to writing code for this and I can only contribute an idea at this point:

The fundamental idea is to create layers such that each layer comprises packages required by the same images and only by those images. So there's this idea of minimalism, and of a "canonical" layering. Then, if the resulting layering breaks the maximum number of layers allowed for a given image, it's possible to perform merge operations (described further below) on those layers.

Formally, suppose you want to build a known, finite set *I* of images. Let *P* be the union of the closures of the contents of the images in *I* (i.e. the set of all packages to be distributed among layers), and *Gp* the dependency graph of the packages in *P*. Let *R* be the relation over *P* such that *pRq* if and only if the set of images that require package *p* is equal to the set of images that require package *q*. *R* is an equivalence relation. Then, the candidate layers are the nodes of the (directed) quotient graph *Gp/R*. The layers to be used to build a final image are those whose contents are required by that image.

Before going any further, here's a practical example: suppose you want to make images *1*, *2* and *3* with the following contents:

* *1*: `[a, b]`
* *2*: `[c]`
* *3*: `[f]`

where the packages in *P* have the following dependency graph (with arrows pointing down so dependents are on top and dependencies are towards the bottom):

```
a   b   c
 \ / \ / \
  d   e   f
 / \ / \ /
g   h   i
```

There are several ways to compute the quotient graph. An intuitive but sub-optimal one is to first compute the mapping of packages to sets of images that require them:

| Package | Images that need it |
|---------|---------------------|
| `a`     | {1}                 |
| `b`     | {1}                 |
| `c`     | {2}                 |
| `d`     | {1}                 |
| `e`     | {1, 2}              |
| `f`     | {2, 3}              |
| `g`     | {1}                 |
| `h`     | {1, 2}              |
| `i`     | {1, 2, 3}           |

and then to invert that mapping and regroup the packages corresponding to a given set of images:

| Set of images | Packages that are required only by those images |
|---------------|-------------------------------------------------|
| {1}           | `[a, b, d, g]`                                  |
| {2}           | `[c]`                                           |
| {1, 2}        | `[e, h]`                                        |
| {2, 3}        | `[f]`                                           |
| {1, 2, 3}     | `[i]`                                           |

The sets of packages in that second column are the (contents of the) candidate layers. The quotient graph that they form can be built from this table because it's a subgraph of the graph induced by the subset relation over the sets of images in the first column (more on that later).

Here's the quotient graph, with each row of the above table reproduced as a node (arrows still pointing down, this graph is also directed):

```
{1} [a, b, d, g]       {2} [c]
         \              /  \
          \            /    \
           \          /      \
          {1, 2} [e, h]     {2, 3} [f]
                 \          /
                  \        /
                   \      /
               {1, 2, 3} [i]
```

Say you want to build image *2*. You would take the layers corresponding to the "image sets" containing *2*: `{2} [c]`, `{1, 2} [e, h]`, `{2, 3} [f]` and `{1, 2, 3} [i]`.

Note: the algorithm we presented above to compute the quotient graph is sub-optimal. The optimal algorithm (I mean for this particular problem, not to compute quotient graphs in general) is to traverse the full dependency graph *Gp* in topological order starting at the roots defined by the image contents and, as you go, to mark the packages with the images that need them.

We can see that as we go down this graph of layers, the layers become required by more images. A node's image set is always a strict superset of any of its parents' image set.

Indeed, let *(S, Q)* be a node of the quotient graph of layers where *S* is the layer's image set and *Q* is the set of packages in the layer, and let *(S', Q')* be a parent node of *(S, Q)*. By definition of the original graph *Gp* as a dependency graph, at least one package in *Q* is a dependency of some package in *Q'*. Since the packages in *Q'* are required by the images in *S'*, it follows that those packages in *Q* are transitively required by the images in *S'*. Since *Q* is an equivalence class for relation *R* (reminder: *pRq* if and only if packages *p* and *q* have the exact same "requiring images"), it follows that all packages in *Q* are required by the images in *S'*. Since *S* is the exact set of images that require the packages in *Q*, and *S ≠ S'* (otherwise they wouldn't form two distinct nodes), we conclude that *S' ⊊ S*.

Once we have the layers that form an image, the order in which they're stacked to produce the image is arbitrary but it seems best if it follows a topological ordering of the graph of layers, i.e. the deepest layer in the Docker image is needed by the most images so it should also be the lowest layer in the graph of layers, and vice versa for the top layer which is the most image-specific.

It is possible that the number of layers generated by this method exceeds some allowed maximum. Maybe the graph of layers produces a set of layers small enough for one image but too large for another. In that case, we need to merge some layers that are required by that image that needs fewer layers. Those merges will make our solution less optimal so as to satisfy the constraint. There are two possible approaches: either we push packages down from image- and application-specific layers into layers where they're not needed by all images, or we bubble packages from lower, shared layers, up towards the more image- and application-specific layers, but they will get duplicated across layers. I think it's best not to add to an image packages that were not requested by the user. So that leaves the second option:

Consider a node *(S,Q)* in the graph of layers and call *(s1, q1), ..., (sn, qn)* its parent nodes. By definition of the graph of layers, all the packages in *Q* are needed by the images in the *s_i*, associated to its parent nodes (the nodes above). So we can safely remove that layer from the graph and merge its package set *Q* "upwards" into the package sets *qi* of the parent nodes. In fact, it is sufficient to merge *Q* into any subset of its parents *{ (s'1, q'1), ..., (s'm, q'm) }* such that *S = s'1 U ... U s'm*, because what matters is that no image loses the packages it needs. (I'm not sure what happens if the *s'i* overlap though. Two layers required by the image would have the same nix store paths, not sure what happens then.)

Note: it's possible to prove that if an upwards merge is at all possible, then you need look no further than into parent nodes to find a viable set of merge "targets", i.e. that you don't have to merge into farther ancestor nodes to guarantee that all images will get the packages they need, but that proof is easy and left to the reader.

In the example, we can merge `{1, 2} [e, h]` into `{1} [a, b, d, g]` and `{2} [c]`, which gives us an updated graph:

```
{1} [a, b, d, g, e, h]   {2} [c, e, h]
             \              |   \
              \             |    \
               \            |     \
                \           |   {2, 3} [f]
                 \          |     /
                  \         |    /
                   \        |   /
                   {1, 2, 3} [i]
```

Images *1* and *2* still have all the packages they need and nothing has changed for image *3*.

More interestingly, for `{1, 2, 3} [i]`, there are several possible merges because there are several ways to express *{1, 2, 3}* as a union of the image sets of parent (and even grandparent) nodes:

*{1, 2, 3} = {1} U {2, 3} = {1, 2} U {2, 3} = {1} U {1, 2} U {2, 3} = ...*

Here's the result of merging `{1, 2, 3} [i]` into `{1} [a, b, d, g]` and `{2, 3} [f]`:

```
{1} [a, b, d, g, i]    {2} [c]
         \              /  \
          \            /    \
           \          /      \
          {1, 2} [e, h]     {2, 3} [f, i]
```

Because we merged into a grandparent, now package `e` which depends on `i` appears above it, but the layers will still work to produce the desired images.

At this point one can wonder when such opportunities for upwards merges are present in a graph of layers, and the answer is "in most cases that are of interest to us". Let's imagine that for a given layer node *(S, Q)*, there are no *(s1, q1), ..., (sn, qn)* among its parents such that *S = s1 U ... U sn*. In other words, some images in *S* are nowhere to be found in the *si*.

In our example, trivially, a layer node such as `{2} [c, e, h]` satisfies this condition since it is specific to one image. It cannot be merged upwards since there's no upper layer to merge it into. But this condition of "unmergeability" is also satisfied by `{2, 3} [f]` because *3* does not occur in its parent nodes' image sets. This occurs because there is no package required by image *3* that is not also required by another image.

I think it is rare enough for an image to have no package specific to it that we can assume upwards merges will almost always be possible. But this can happen if you make a final, tagged image containing, say, Chrome and Firefox, and one containing only Firefox.

With that being said, how do you choose among the many possible upwards merges? A (naive?) measure of how good an upwards merge is is how many extra bytes it introduces in the layers as a whole. If packages *p1, ..., pn* in layer *Q* get duplicated across *d* parent layers and then *Q* gets removed then the net weight gain of the operation is *(d - 1) \* weight(Q) = (d - 1) \* (weight(p1) + ... + weight(pn))*.

Minimizing the *d*-factor for a given layer node *(S, Q)* is easy: just search among *(S, Q)*'s parent nodes *(s1, q1), ..., (sm, qm)*. Since their image sets are the largest strict subsets of *S* to be found in the graph, the smallest union of *si* yielding *S* will most easily come from them.

So to search for the best candidate upwards merges, walk the graph of layers topologically (actually, only the subgraph that concerns images that have too many layers) and at each node, if it can be used for an upwards merge, calculate its *d* factor and its potential net weight gain.

Let's assume that a set *Q* of packages has been merged into *q1*, ..., *qm*. Then, each *qi*'s weight has increased by *weight(Q)* so the net weight gain of upwards-merging *qi* itself has increased by *(di - 1) \* weight(Q)* where *di* is the *d*-factor of *(si, qi)*.

As you traverse the graph and compute the candidate upwards merges, store them in a min-priority queue. Then, get popping and merging until you've reached the desired number of layers. As you remove elements from the queue and perform the corresponding merges, also update the priorities of the candidate merges of the fattened parent *qi* layers (some kind of "decrease key" operation on the priority queue, or even "k-decrease key" maybe?).

This weight gain minimization approach may not be the best though. Maybe it's best to merge more often closer to the bottom of the graph because the packages there are shared the most and change the least, whereas up top any large layer created by merges would have to be rebuilt if a package changes which happens more often there, close to applications. I suspect the lowest-level packages tend to be small though, so these the goals of merging only small layers and merging only deep layers could converge.

Another interesting question to ask is how the layering produced by this technique evolves as images are added or removed, and as image contents and packages evolve. We would like to be able to simply re-run the algorithm and be able to reuse most of the previously-built layers, especially if they're deep or big. And then there's the question of how layer merges interact with those evolutions, but hopefully from one evolution to the next the layers selected for merging and therefore the resulting merged layers would remain the same. I haven't gone very far thinking about those problems.

A new image *x* could be added. Any packages that it introduces that are not already needed by other images end up in a layer specific to *x*. Those packages could depend on packages already somewhere in the graph, so edges would be introduced and layers might get split as some of their packages would now belong in a different *R*-equivalence class. The new image *x* will reuse layers that already contain only packages it needs, but if a package that *x* requires is only ever present in layers together with packages *x* doesn't require, then at least one of those layers needs to be split.

An image *x* could be removed. The opposite of the above would happen. The layer specific to *x*, if it exists, would disappear. If there exists a pair of layers with image sets *S* and *S U {x}* (where *S* doesn't contain *x*) then removing *x* would allow us to merge those layers.

Then there are the cases of adding packages to an image that are already in *P* (therefore somewhere in the graph), adding entirely new packages (which may introduce new edges in *Gp*), updating the dependencies of a package, removing a package, etc...

For completeness' sake, updating a package in any way, even when its dependencies don't change, causes the layers it belongs to and their ancestors in the graph to need a rebuild.

That's all from me, please tell me what you think, or if I've made errors or omitted something. Thanks for reading!

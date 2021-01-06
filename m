From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockerTools.buildLayeredImage creates skewed sized layers
Date: Wed, 06 Jan 2021 11:22:51 +0000
Message-ID: <48462.c755243888@nixpkgs.nixlore.dev>
In-Reply-To: <48462@nixpkgs.nixlore.dev>
References: <48462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48462#issuecomment-755243888
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For a new function, another possible approach is to let the user determine the grouping using an algorithm that takes
 - a starting set (the entire closure)
 - `splitPaths`: a small set of user input store paths that is known to vary between *successive* builds. This will probably reference the main store path.

Emphasis is on successive, because this does not try to deduplicate much between dissimilar image with some matching store paths.

It could then fold over `splitPaths`: `fold f [wholeClosure] splitPaths`, iterating on the layers starting with `wholeClosure`.
`f` will split *each* layer into potentially three layers.
First, we check whether `splitPath` occurs in the layer. If not, we return the layer as is.
Then, we compute the intersection between the `splitPath` closure and the closure of the layer after removing `splitPath` itself. This represents the commonalities.
With this intersection, we can return the layers
 - the intersection, containing commonalities
 - `splitPath` closure the commonalities removed
 - the remainder of the layer, with `splitPath` and the commonalities removed

This looks like it has _O(3^#`splitPaths`)_ worst case complexity, but fear not: the complexity is also bounded by _O(#items(`wholeClosure`) * #splitPaths)_ because no store path is duplicated. A clever implementation could bring the average down further, but I don't think we have a performance issue here.

##### Comparing to `buildLayeredImage`

Because this solution operates entirely on set operations of closures specified by humans, instead of low-level store path based heuristics, it will only split layers across fairly high-level boundaries. Another way to see this is if you'd refactor a derivation by splitting out a dependency, you won't cause new layer, unless it happens to introduce a new commonality with another `splitPath` or the whole closure, which is rare.

This approach will not guarantee reuse between distinct images (ie not versions of the same image), although it may still cause some happy collisions.


##### Comparing to `buildImage`

`buildImage` itself creates a single layer, so we should be comparing to a chain of `buildImage`, which behaves like a Dockerfile.
Besides the downside of having to copy files over and over when low layers change, it can only find commonalities with entire previous layers. It's not always feasible to find these commonalities, unless you want to explicitly specify layers for low-level store paths like for your libc, or some set of libraries that should change as your image evolves but will most likely bitrot.

You lose a little bit of control using this solution, but it seems unlikely that it will cause the number of layers to increase by too much. If it does, you can reduce the number of `splitPaths`.

##### Further optimization: split "configuration"

This is somewhat independent of the algorithm I'm proposing and can probably be applied to the other approaches as well.
One problem that the algorithm may suffer from is having too few `splitPaths`, causing large "remainder" layers which change too often. Although the prior can only be solved by deferring to another clever algorithm like @tomberek's or the existing one; we can improve the latter by detecting which files are "configuration". Small files near the top of the closure are typically configuration files like `/etc` contents, startup scripts and such that don't benefit from multiple layers, yet change more often than the big "remainder" layer. By taking those out of that layer, we reduce number of versions of that big layer.

This is similar to the "customization layer" but also applies to store paths and it's automatic. Maybe it's not similar, except for the name.

##### Erroneous `splitPaths`

Despite their small number, `splitPaths` still have to be maintained. Depending on how the expression is design, by accident, one of the `splitPaths` could start referring to a path that's not in the actual image closure. This should be reported as an error, both to avoid accidental inclusion of irrelevant paths, and to provide an opportunity to fix the problem.

##### Call to action

This idea has been sitting in the back of my mind for a while, but I don't suffer from this issue. So as much as I'd like to see an implementation, and I hate to say it, I can't justify implementing it as things stand.
So if anyone is looking for an interesting project, or wants to solve the problem really bad, please give it a shot, ask me if anything is unclear and I'd be happy to review.

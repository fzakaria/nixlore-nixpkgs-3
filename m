From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename dependency attributes
Date: Wed, 14 Jul 2021 11:31:30 +0000
Message-ID: <28327.c879815573@nixpkgs.nixlore.dev>
In-Reply-To: <28327@nixpkgs.nixlore.dev>
References: <28327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28327#issuecomment-879815573
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still relevant. The dependency attributes are confusing to newcomers, even just the `buildInputs`/`nativeBuildInputs` ones. Just encountered [another](https://github.com/NixOS/nixpkgs/pull/130105/files#r669390877) example.

The systematic names are even worse for newcomers. `target` is nearly always irrelevant, so I believe it is desirable to omit this aspect from the two dominant dependency attribute names. Those who do need to work with badly designed compilers will have to read docs, as they already do.

`buildInputs` is an awful name because it is too generic by itself. A derivation represents a build, and everything that the derivation consists of is input to the build. So surely it has a more specific meaning? Maybe it's about the inputs that are responsible for executing the build? It has `build` in the name, so that must be it. Well, no.
`nativeBuildInputs` is similarly awful. `native` describes a situation where no translation is necessary, ie a relation between two `system`-typed variables. It gives no clue as to which variables are equal.

### Then what

Currently my best name for `buildInputs` is `components`. This word suggests that the dependencies have the same role as our own. This leads to the correct conclusion that these dependencies' outputs must be suitable for becoming part of our own output.

For `nativeBuildInputs`, I'd choose `buildTools`. This suggests that the dependencies will be used as tools for the build process. Hence they must be executable by the derivation builder.

These are very clear names that work for the vast vast majority of builds. I hope we can adopt names like these. I'll suggest a scheme below, but I hope we can at least change the legacy names.

### Bonus scheme

It would be great if we could generalize these understandable names to the more exotic dependency relations that involve target. I find it hard to judge my own understanding of the subject, but I'll give it a shot:

| Current name | @roberth's Suggested name | Host is | Target is | @roberth's Simplistic summary
|--------------------|----------------|----------|-------------|---------------|
| `depsBuildBuild` | `bootstrapTools` | build platform | build platform | The dependency is used as a compiler whose output only runs during the derivation. |
| `nativeBuildInputs` | **`buildTools`** | build platform | host platform | The dependency is used as a regular build tool. Target-independent or produces code that runs on the host.
| `depsBuildTarget` | `targetTools` | build platform | target platform | The dependency is used as a compiler for the target's runtime system. Bad form. |
| `depsHostHost` | `bootstrapComponents` but mostly irrelevant | host platform | host platform | Currently redundant; we use `depsBuildBuild` instead. We don't even have tests for this. Apparently, metaprogramming dependencies don't need to be injected by the compiler, so far. |
| `buildInputs` | **`components`** | host platform | target platform | The dependency is of the same type as this derivation: outputs are suitable for static or dynamic inclusion in the output. Propagation works without change of role (index). |
| `depsTargetTarget` | `targetComponents` | target platform | target platform | The dependency is a component that the tool we're building will inject into its compilation outputs. |

While this scheme doesn't map systematically to the underlying implementation, I don't believe that's relevant, because we ought to be designing an interface.
With my suggested naming scheme, two rules apply that lead to a basic but correct understanding:

 - `*Tools`: dependency runs during my build
 - `*Components`: dependency doesn't run during my build

When a stdenv user encounters an advanced use case, they'll already know whether their dependency is a tool or component, so they only have to read through one or two variations of, say, `*Tools`.

I also expect `components` to help with the intuition around propagation and setup hooks, the thought being: component builds are like my own build, so their propagation and setup hooks behave like my own.

In fact, I believe presenting tables like these is only helpful for those working on stdenv and harmful to those who try to understand cross compilation for their use case or even just how to get things to work with strictDeps in the future. You really don't have to understand the implementation and interrelation of these dependency roles to work with them. It's like teaching full on monads to someone who only needs to work with lists and only once a month.
They're just too condensed and anyone who thinks they're a "visual learner" (debunked concept btw) will try to understand the whole table, which is not productive and seems to turn people away.

As hinted, I'm open to all suggestions to improve the naming scheme, or to help me fix anything I've presented wrong. After all, it's a tricky subject and even trickier to convey understandably.

From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Rename dependency attributes
Date: Wed, 16 Aug 2017 23:15:43 +0000
Message-ID: <28327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28327
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nativeBuildInputs`, `buildInputs`, `propagatedNativeBuildInputs`, and `propagatedBuildInputs` are horrible names:

 - Word order + capitalization impedes easy grepping
 - `native` is vague wrt cross compilation
 -  build time vs run time usage is unclear
 -  both the `host` platform and `target` platform of dependencies can be varied, so in fact there is 2 axis of "native" vs "foreignness"

In https://github.com/NixOS/nixpkgs/pull/26805 I do add 4 more sorts of dependencies giving us:

| Current name | @Ericson2314's Ideal name | Host is | Target is |
|--------------------|----------------|----------|-------------|
| `depsBuildBuild` | `depsBuildBuild` | build platform | build platform |
| `nativeBuildInputs` | `depsBuildHost` | build platform | host platform |
| `depsBuildTarget` | `depsBuildTarget` | build platform | target platform
| `depsHostHost` | `depsHostHost` | host platform | host platform
| `buildInputs` | `depsHostTarget` | host platform | target platform
| `depsTargetTarget` | `depsTargetTarget` | target platform | target platform |

A disadvantages of these names, per the comments below, is for the vast majority of deps the target platform is irrelevant---my names are unintuitive and noisy in this case.

N.B. I'd love to structure things purely when the deps are needed---run time or build time---which is a pretty understandable concept even for those who have never heard of cross compiling. But this just isn't correct (yet). Firstly, it isn't enough granularity---see when dependent's host = depender's build, there's 3 possible target platforms. Worse, host=host dependencies may be used in all possible ways: only at build-time (static linking), only at run-time (dynamic loading of plugin library), or both (linking and headers).

--------------------------------------------

A completely different approach would be rely more on language-specific builders: For C, let people think in terms of headers (and pkg-config files, etc) and libraries (dynamic or static), and then C-specific infrastructure would take care of everything behind the scenes regarding propagation and multiple outputs. I should probably elaborate this approach more fully in the another issue or RFC.

Split out from https://github.com/NixOS/nixpkgs/issues/4855


CC @dezgeg @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28327

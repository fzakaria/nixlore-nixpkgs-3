From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Fri, 30 Jun 2017 21:19:39 +0000
Message-ID: <4855.c312375324@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-312375324
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In https://github.com/NixOS/nixpkgs/pull/26805 I do add 4 more sorts of dependencies giving us:

| Current name | Ideal name | Host is | Target is |
|--------------------|----------------|----------|-------------|
| `depsBuildBuild` | `depsBuildBuild` | build platform | build platform |
| `nativeBuildInputs` | `depsBuildHost` | build platform | host platform |
| `__depsBuildTarget` | `__depsBuildTarget` | build platform | target platform
| `__depsHostHost` | `__depsHostHost` | host platform | host platform
| `buildInputs` | `depsHostTarget` | host platform | target platform
| `__depsTargetTarget` | `__depsTargetTarget` | target platform | target platform |

Packages do not care what the build platform of the dep is, because they merely need it to exist. In practice however, the build platform of the dep is the build platform of the consumer.

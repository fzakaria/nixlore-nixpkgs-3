From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 21:18:04 +0000
Message-ID: <35543.c368653792@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368653792
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mmmm there is some symmetry / other logic in the existing names I want to lay out first before thinking about improvements:

1. `depsBuildBuild` is because there would be *all* combinations of `deps{Build,Host,Target}{Build,Host,Target}` satisfying the restriction that the second build/host/target is less than or equal the first, given the order `Build < Host, Target`. That gives us:
   - `depsBuildBuild`
   - `depsBuildHost`
   - `depsBuildTarget`
   - `depsHostHost`
   - `depsHostTarget`
   - `depsTargetTarget`
  Its unfortunate, but unavoidable that there really is *two* axes here.
2. As per the manual, I didn't want to break back compat, so `buildInputs == depsHostTarget` and `nativeBuildInputs == depsBuildHost`. Only the legacy names are supports cause I need only one name in bash and it would be weird to rename.

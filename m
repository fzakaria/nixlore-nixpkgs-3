From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildPackages should not know about the top-level targetPlatform
Date: Mon, 26 Feb 2018 21:46:07 +0000
Message-ID: <35543.c368661916@nixpkgs.nixlore.dev>
In-Reply-To: <35543@nixpkgs.nixlore.dev>
References: <35543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35543#issuecomment-368661916
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> - depsBuildTarget
> - depsHostHost
> - depsTargetTarget

These seem like pathological cases to me. Can you show real examples? I'm fine with keeping support for them under the hood just in case, but it seems odd to change the normal interface based on their theoretical possibility.

So, in my nomenclature, `depsBuildBuild` would be `nativeBuildInputs`, `depsBuildHost` would `crossBuildInputs`, and `depsHostTarget` would be `buildInputs` (or, ideally, `buildInputs`, `crossInputs`, and `inputs`).

> As per the manual, I didn't want to break back compat, so buildInputs == depsHostTarget and nativeBuildInputs == depsBuildHost.

I disagree that the old semantics was `nativeBuildInputs == depsBuildHost`. In most cases, there's no difference from `depsBuildBuild`. So what cases are left? If a tool needs a native version of itself, like `guile`, you want `depsBuildBuild` so you don't rebuild twice. If a tool needs a cross-compiler, that's almost always wrapped up in a `mkDerivation` variant. If some end-developer is asking for a compiler in `nativeBuildInputs`, they almost certainly want a build-system native one. Is there anywhere where `nativeBuildInputs` makes *more* sense as `depsBuildHost`?

> It's "packages that run on your target."

Yes, but I still maintain the terminology is confusing. When you say "your target" in this context, I think "the place this build will run", not "the place the things this build will build will run".

> I just didn't know an easier way to be backwards compatible.

I'm talking about working toward the future now. I think the system you've built so far has validated itself beyond imagination, you've literally revolutionized cross-compilation IMO. Now let's make a transition path and clean up.

> Ah so this would be like depsBuildWhatever, in my naming scheme? 

No, this seems more complicated than it needs to be. Someday in the future I'd like Nix to be able to do things like "satisfy this input with either a native or cross-compiled variant of this package, whichever is easier for you", and in that hypothetical world this might make sense, but I agree on choosing a default.

> target = host + 1 (of which depsBuildHost and depsHostTarget are examples) is the sanest default if one has to be choosen.

I just disagree that this is the right one.

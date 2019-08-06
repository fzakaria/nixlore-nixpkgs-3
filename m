From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Improve sequoia package expression
Date: Tue, 06 Aug 2019 08:53:12 +0000
Message-ID: <65724.c518576675@nixpkgs.nixlore.dev>
In-Reply-To: <65724@nixpkgs.nixlore.dev>
References: <65724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65724#issuecomment-518576675
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the double build is because of the override in python-modules.nix

@johringer I've also noticed it seems to be building the package twice. According to upstream's `Makefile`, I think the first `make build` is a debug build and it is needed for the `checkPhase`. The build we see afterwards (from `installPhase`) is a release type build. I think maybe `make build` shouldn't be necessary, and that we can skip it and start with `make test` right away.

Another option could be starting never the less with `buildPhase` running `make build-release` which is a bit more pragmatic and consistent with the usual phases.

> it might be worth while to have a sequoia-unwrapped package for the base rust package, and then just have a wrapper around different language bindings. They only have python now, but it's a C-api, so it opens the doors to many.

In your mind, what files do you think should appear in the `-unwrapped` and the wrapped packages? If you are thinking about putting only the executables (`sq` and `sqv`) in the `-unwrapped` package, then perhaps a better approach would be using a split output? There really is, nothing to wrap - there are no special environment variables that need to be set in order for the executables to work. I'm just speaking from my experience when encountering wrapped and unwrapped packages in the repo so feel free to object me.

We _can_ (I've had a discussion about it with @FRidh [here](https://github.com/NixOS/nixpkgs/pull/65475#issuecomment-517288504)) split the output to `"bin"` and `"dev"`. This might be useful though we already support disabling Python bindings all together via the `pythonSupport` argument.

What do you think about the matter @worldofpeace?

> With my patch @doronbehar?

I've pushed a new version which includes your suggestions. However, due to the concern stated above regarding "What `make` target to use in each phase?", perhaps we should never the less override the phases?

From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-coverage: init at 0.0.3
Date: Tue, 17 Mar 2020 13:51:21 +0000
Message-ID: <82779.rc393693514@nixpkgs.nixlore.dev>
In-Reply-To: <82779.rc393680023@nixpkgs.nixlore.dev>
References: <82779@nixpkgs.nixlore.dev> <82779.rc393680023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82779#discussion_r393693514
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -91,9 +91,29 @@ let
> [...]
> +        let patched = patchBinwrap [elm elmi-to-json] nodePkgs.elm-coverage;
> +        in patched.override {
> +          preRebuild = ''
> +            sed 's/\"install\".*/\"install\":\"echo no-op\"/g' --in-place package.json
> +
> +            # This should not be needed (thanks to binwrap* being nooped) but for some reason it still needs to be done
> +            # in case of just this package
> +            sed 's/\"install\".*/\"install\":\"echo no-op\",/g' --in-place node_modules/elmi-to-json/package.json

That's the case of `elm-verify-examples` as well and in that case the `writeScriptBin` works as expected. I have a bad feeling that this somewhat depends on how `PATH` is being defined and potentially in case of this package the version from `node_modules/.bin` takes precedence over the script. That would be very unfortunate behavior. If that's the case we need a better way to patch this.

`binwrap` package also provides library functions which can (and are) called from packages code (and hopefully should just check the binaries are already present and do nothing). I think if we would try to avoid installing that package in any way we would need to do a lot of patching in source files. One thing that comes to mind is to let npm install the library but remove its bin files.

Some part of me always wants to start crying every time I start considering doing hacks like this but so far I don't have idea about how to solve these issues in more robust way.

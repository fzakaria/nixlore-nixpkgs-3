From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages.elm-coverage: init at 0.0.3
Date: Tue, 17 Mar 2020 13:31:12 +0000
Message-ID: <82779.rc393680023@nixpkgs.nixlore.dev>
In-Reply-To: <82779.patch.baf37aabad31@nixpkgs.nixlore.dev>
References: <82779@nixpkgs.nixlore.dev> <82779.patch.baf37aabad31@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82779#discussion_r393680023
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

This is the biggest hack and I can't really explain why is needed.

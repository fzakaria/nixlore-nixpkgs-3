From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-app-engine-go-sdk: fix error on macOS
Date: Wed, 31 May 2017 21:36:59 +0000
Message-ID: <26276.rc119480349@nixpkgs.nixlore.dev>
In-Reply-To: <26276.patch.682b0ec0e101@nixpkgs.nixlore.dev>
References: <26276@nixpkgs.nixlore.dev> <26276.patch.682b0ec0e101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26276#discussion_r119480349
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/google-app-engine-go-sdk/default.nix b/pkgs/development/tools/google-app-engine-go-sdk/default.nix
> @@ -17,17 +19,17 @@ stdenv.mkDerivation rec {
> [...]
>    installPhase = ''
>      mkdir -p $out/bin $out/share/
>      cp -r "$src" "$out/share/go_appengine"
>  
>      # create wrappers with correct env
>      for i in goapp appcfg.py; do
> -      ln -s "$out/share/go_appengine/$i" "$out/bin/$i"
> +      makeWrapper "$out/share/go_appengine/$i" "$out/bin/$i" \

Have you read the [python](http://nixos.org/nixpkgs/manual/#python) section in the manual? `buildPythonApplication` might be useful here.

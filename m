From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/less configure less with module
Date: Mon, 29 Jan 2018 12:18:42 +0000
Message-ID: <34381.rc164414052@nixpkgs.nixlore.dev>
In-Reply-To: <34381.patch.288898d6f1dc@nixpkgs.nixlore.dev>
References: <34381@nixpkgs.nixlore.dev> <34381.patch.288898d6f1dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34381#discussion_r164414052
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/less.nix b/nixos/modules/programs/less.nix
> @@ -0,0 +1,123 @@
> [...]
> +  '';
> +
> +  lessKey = pkgs.runCommand "lesskey"
> +            { src = pkgs.writeText "lessconfig" configFile; }
> +            "${pkgs.less}/bin/lesskey -o $out $src";
> +
> +  lessPipe = pkgs.writeScriptBin "lesspipe.sh" ''
> +    #! /bin/sh

Should I change it to `#!${stdenv.shell}`?

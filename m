From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: formating the config file
Date: Sun, 24 Feb 2019 15:50:25 +0000
Message-ID: <56280.rc259626805@nixpkgs.nixlore.dev>
In-Reply-To: <56280.patch.0394b177c709@nixpkgs.nixlore.dev>
References: <56280@nixpkgs.nixlore.dev> <56280.patch.0394b177c709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56280#discussion_r259626805
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -44,7 +44,25 @@ let
> [...]
> +
> +  configFile = pkgs.stdenv.mkDerivation {
> +    name = "nginx-config";
> +    src = "";
> +    phases = [ "installPhase" ];
> +    installPhase = ''
> +      mkdir $out
> +      awk -f ${awkFormat} ${pre-configFile} | sed '/^\s*$/d' > $out/nginx.conf

There's `pkgs.runCommand` when you only need to run a command.

And you can output the file directly to `$out`, no need to make it a folder.

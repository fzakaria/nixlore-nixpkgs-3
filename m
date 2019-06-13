From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pixiecore: initial commit
Date: Thu, 13 Jun 2019 21:18:02 +0000
Message-ID: <62113.rc293580877@nixpkgs.nixlore.dev>
In-Reply-To: <62113.rc291411514@nixpkgs.nixlore.dev>
References: <62113@nixpkgs.nixlore.dev> <62113.rc291411514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62113#discussion_r293580877
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pixiecore.nix b/nixos/modules/services/networking/pixiecore.nix
> @@ -0,0 +1,102 @@
> [...]
> +        type = types.string;
> +        default = "";
> +        description = "Initrd path";
> +      };
> +
> +      cmdLine = mkOption {
> +        type = types.nullOr types.string;
> +        default = "";

Having it be `types.string` (without `nullOr` and `default = ""` would make more sense to me, unless no command line should be different from an empty command line.

(Also note that as currently implemented the `--cmdline` argument is passed iff `cmdLine` is not `""`, so it'll be passed if it's `null` and this will probably break)

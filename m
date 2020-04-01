From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Wed, 01 Apr 2020 10:44:27 +0000
Message-ID: <74316.rc401522640@nixpkgs.nixlore.dev>
In-Reply-To: <74316.rc389382758@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.rc389382758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r401522640
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -42,8 +42,127 @@ let
> [...]
> +          type = either str path;
> +          default = "";
> +          description = "Optional mount source path. If omitted, the specified path will be mounted from the host to the same path in the container.";
> +        };
> +        mountOption = mkOption {
> +          type = str;
> +          default = "";
> +          description = "Optional mount options. See https://www.freedesktop.org/software/systemd/man/systemd-nspawn.html#Mount%20Options for more info.";

Thanks, fixed.

BTH, any documentation of the xml?

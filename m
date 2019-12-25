From: "tekeri" <tekeri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Wed, 25 Dec 2019 08:17:46 +0000
Message-ID: <74316.rc361278165@nixpkgs.nixlore.dev>
In-Reply-To: <74316.rc357924002@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.rc357924002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r361278165
X-GitHub-Login: tekeri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -42,8 +42,61 @@ let
> [...]
> +      options = {
> +        source = mkOption {
> +          type = types.str;
> +          default = "";
> +          description = "mount source path";
> +        };
> +        mountOption = mkOption {
> +          type = types.str;

I came back. we may specify like 'mount=700,uid=0,gid=0' as a mount options of tmpfs, so enum types would not fit here.

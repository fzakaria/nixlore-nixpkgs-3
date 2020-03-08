From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: enrich systemd.nspawn.* options
Date: Sun, 08 Mar 2020 15:52:35 +0000
Message-ID: <74316.rc389381736@nixpkgs.nixlore.dev>
In-Reply-To: <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
References: <74316@nixpkgs.nixlore.dev> <74316.patch.701dec44f329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74316#discussion_r389381736
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd-nspawn.nix b/nixos/modules/system/boot/systemd-nspawn.nix
> @@ -42,8 +42,127 @@ let
> [...]
> +      (dest: { source, mountOption, ... }:
> +        if mountOption != "" then "${mountType}=${source}:${dest}:${mountOption}"
> +        else if source != "" then "${mountType}=${source}:${dest}"
> +        else "${mountType}=${dest}")
> +      attrs);
> +  */
> +  fromTmpfsMounts = map (dest:
> +    if builtins.isString dest then toString dest

If `isString dest` is `true`, the `toString` shouldn't be needed, right?

From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/initrd: add `boot.initrd.credentials`
Date: Tue, 22 Dec 2026 19:07:28 +0000
Message-ID: <603760.rc5022483215@nixpkgs.nixlore.dev>
In-Reply-To: <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
References: <603760@nixpkgs.nixlore.dev> <603760.patch.984ffd72f685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603760#discussion_r5022483215
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/stage-1.nix b/nixos/modules/system/boot/stage-1.nix
> @@ -196,6 +270,79 @@ in
> [...]
>      };
>  
> +    boot.initrd.credentials = {
> +      creds = mkOption {
> +        default = { };
> +        type = types.attrsOf (types.nullOr types.path);
> +        description = ''
> +          Credentials to append to the initrd using {command}`systemd-creds`.

This should mention all the limits around sd creds:

- 1MiB max
- sources must be regular files
- output is always a base64 encoded thing, never raw
- every credential are re-encrypted for every generation at bootloader install time

I'd say?

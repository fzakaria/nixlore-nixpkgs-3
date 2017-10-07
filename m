From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xautolock: rewrite and add some options
Date: Sat, 07 Oct 2017 08:08:33 +0000
Message-ID: <30128.rc143325728@nixpkgs.nixlore.dev>
In-Reply-To: <30128.patch.45d9f9c68759@nixpkgs.nixlore.dev>
References: <30128@nixpkgs.nixlore.dev> <30128.patch.45d9f9c68759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30128#discussion_r143325728
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xautolock.nix b/nixos/modules/services/x11/xautolock.nix
> @@ -45,28 +55,80 @@ in
> [...]
>              Notification script to be used to warn about the pending autolock.
>            '';
>          };
> +
> +        killer = mkOption {
> +          default = null; # default according to `man xautolock` is none
> +          example = "systemctl suspend";
> +          type = types.string;

must be `types.nullOr types.string`.
I left this one empty and I got ``error: The option value `services.xserver.xautolock.killer' in `/home/ma27/Projects/nixpkgs/nixos/modules/services/x11/xautolock.nix' is not a string.``

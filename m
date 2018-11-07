From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] display-manager: allow executable background
Date: Wed, 07 Nov 2018 14:52:34 +0000
Message-ID: <49492.rc231536062@nixpkgs.nixlore.dev>
In-Reply-To: <49492.patch.05ad5137ee2a@nixpkgs.nixlore.dev>
References: <49492@nixpkgs.nixlore.dev> <49492.patch.05ad5137ee2a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49492#discussion_r231536062
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/desktop-managers/default.nix b/nixos/modules/services/x11/desktop-managers/default.nix
> @@ -73,7 +73,9 @@ in
>              manage = "desktop";
>              start = d.start
>              + optionalString (needBGCond d) ''
> -              if [ -e $HOME/.background-image ]; then
> +              if [ -x $HOME/.background-image ]; then

This will execute JPGs copied from a FAT filesystems, which often have the executable bit set in VFS due to permissive mount options. You could check for a `#!` or ELF magic bytes.

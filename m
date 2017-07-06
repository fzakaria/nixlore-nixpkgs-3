From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add `tmpOnTmpfs` feature from #23912
Date: Thu, 06 Jul 2017 22:26:09 +0000
Message-ID: <27189.rc126031521@nixpkgs.nixlore.dev>
In-Reply-To: <27189.patch.ce09887b3c04@nixpkgs.nixlore.dev>
References: <27189@nixpkgs.nixlore.dev> <27189.patch.ce09887b3c04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27189#discussion_r126031521
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/tmp.nix b/nixos/modules/system/boot/tmp.nix
> @@ -17,10 +25,11 @@ with lib;
> [...]
> 
>      boot.tmpOnTmpfs = mkOption {
> -      type = types.bool;
> +      type = with types; either bool string;
>        default = false;
>        description = ''
>           Whether to mount a tmpfs on <filename>/tmp</filename> during boot.
> +         Setting this to `true` is equivalent to 50% of available memory. For details about valid strings, see `man mount`.

The 50% you are promising is something that will easily break, if upstream changes something. Either document that you do what upstream does, or implement the 50% yourself by figuring out available physical memory, etc.

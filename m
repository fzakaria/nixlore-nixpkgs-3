From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Thu, 06 Jul 2017 23:16:47 +0000
Message-ID: <25724.rc126039473@nixpkgs.nixlore.dev>
In-Reply-To: <25724.rc125621795@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.rc125621795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r126039473
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/grub/pvgrub_image/default.nix b/pkgs/tools/misc/grub/pvgrub_image/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  configs = ./configs;
> +
> +  buildInputs = [ grub2_xen ];
> +
> +  buildCommand = ''
> +    cp "${configs}"/* .
> +    tar -cf memdisk.tar grub.cfg
> +    # We include all modules except all_video.mod as otherwise grub will fail printing "no symbol table"

@michalpalka I like content without words like "I believe" or "probably" better than content that just guesses something. 

While I understand it's hard to know everything, striving to documenting the reasons for failures makes it possible to improve things later on. 

It has already been merged, which is good for continuity, but if you do have a superior understand of exactly why things happen the way they do with all_video.mod, please document it.

From: "michalpalka" <michalpalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pvgrub_image: add package
Date: Wed, 05 Jul 2017 12:22:17 +0000
Message-ID: <25724.rc125627525@nixpkgs.nixlore.dev>
In-Reply-To: <25724.rc125621795@nixpkgs.nixlore.dev>
References: <25724@nixpkgs.nixlore.dev> <25724.rc125621795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25724#discussion_r125627525
X-GitHub-Login: michalpalka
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

The comment is based on my observation that pvgrub fails when we include that module. The website that you linked to concerns booting Xen itself using EFI, which requires compiling grub as an EFI loader. The `all_video.mod` module is probably working in that setup, which does not contradict what I wrote. Please let me know if I should include any clarification in the comment.

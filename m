From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes grub splashImage documentation + implementation
Date: Thu, 24 May 2018 01:22:11 +0000
Message-ID: <40462.rc190442744@nixpkgs.nixlore.dev>
In-Reply-To: <40462.patch.0ccfe14e2577@nixpkgs.nixlore.dev>
References: <40462@nixpkgs.nixlore.dev> <40462.patch.0ccfe14e2577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40462#discussion_r190442744
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -299,12 +299,16 @@ sub GrubFs {
> [...]
> +        if ($suffix eq ".jpg") {
> +            $suffix = ".jpeg";
> +        }
> +        copy $splashImage, "$bootPath/background$suffix" or die "cannot copy $splashImage to $bootPath\n";
>          $conf .= "
> -            insmod png
> -            if background_image " . $grubBoot->path . "/background.png; then
> +            insmod " . substr($suffix, 1) . "

should we validate the suffix is one of N supported formats?

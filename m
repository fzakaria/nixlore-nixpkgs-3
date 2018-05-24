From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fixes grub splashImage documentation + implementation
Date: Thu, 24 May 2018 01:33:34 +0000
Message-ID: <40462.rc190444115@nixpkgs.nixlore.dev>
In-Reply-To: <40462.rc190442744@nixpkgs.nixlore.dev>
References: <40462@nixpkgs.nixlore.dev> <40462.rc190442744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40462#discussion_r190444115
X-GitHub-Login: samueldr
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

The previous behaviour:

 * Image did not load, text mode console

(Just tested) the new behaviour:

 * Exact same thing, image does not load, text mode console.

I'm guessing that an error message is quickly shown and hidden (`error: file '/grub/x86_64-efi/ext.mod`) as it would if I tried `insmod ext` in the console.

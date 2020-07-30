From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Thu, 30 Jul 2020 19:41:36 +0000
Message-ID: <83678.rc463228513@nixpkgs.nixlore.dev>
In-Reply-To: <83678.rc463215940@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.rc463215940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463228513
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -370,6 +373,28 @@ sub GrubFs {
> [...]
> +    rmtree("$bootPath/theme") or die "cannot clean up theme folder in $bootPath\n" if -e "$bootPath/theme";
> +
> +    if ($theme) {
> +        # Copy theme
> +        rcopy($theme, "$bootPath/theme") or die "cannot copy $theme to $bootPath\n";
> +        $conf .= "
> +            # Sets theme.
> +            set theme=" . ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/theme/theme.txt

I copied this from the other code, just following the pattern here... not my department :P

https://github.com/NixOS/nixpkgs/pull/83678/files#diff-3f0e9813c2baa6a4e7f8dbe5fd38ea56L364

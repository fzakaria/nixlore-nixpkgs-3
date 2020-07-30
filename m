From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Thu, 30 Jul 2020 19:16:58 +0000
Message-ID: <83678.rc463215940@nixpkgs.nixlore.dev>
In-Reply-To: <83678.patch.a7a0d79ef3fd@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.patch.a7a0d79ef3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463215940
X-GitHub-Login: samueldr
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

Is it an issue with grub, though ugly, if the path starts with two slashes?

If it isn't we should drop the unnecessary ternary, so the code is easier to understand.

Alternatively, there may be something perl-y that handles paths concatenation for us, rather than doing the hard task ourselves?

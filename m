From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot.loader.grub: add theme option
Date: Fri, 31 Jul 2020 20:49:20 +0000
Message-ID: <83678.rc463829363@nixpkgs.nixlore.dev>
In-Reply-To: <83678.patch.a7a0d79ef3fd@nixpkgs.nixlore.dev>
References: <83678@nixpkgs.nixlore.dev> <83678.patch.a7a0d79ef3fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83678#discussion_r463829363
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/grub/install-grub.pl b/nixos/modules/system/boot/loader/grub/install-grub.pl
> @@ -370,6 +373,28 @@ sub GrubFs {
> [...]
> +
> +         find( { wanted => sub {
> +             if ($_ =~ /\.pf2$/i) {
> +                 $font = File::Spec->abs2rel($_, $theme);
> +                 $conf .= "
> +                     loadfont " . ($grubBoot->path eq "/" ? "" : $grubBoot->path) . "/theme/$font
> +                 ";
> +             }

I'm not sure if you're currently working on it or not, but for the previously stated issue about non-top-level font files:


> > The wanted function takes no arguments but rather does its work through a collection of variables.
> > 
> >     `$File::Find::dir` is the current directory name,
> >     `$_` is the current filename within that directory
> >     `$File::Find::name` is the complete pathname to the file.
> > 
> 
> https://perldoc.perl.org/File/Find.html#The-wanted-function
> 
> I believe you should be able to replace `$_` with `$File::Find::name` to fix the issue with files in subfolders.

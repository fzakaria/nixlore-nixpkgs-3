From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] woeusb: add p7zip to runtime deps enable extra feature
Date: Sat, 06 Oct 2018 20:51:09 +0000
Message-ID: <47982.rc223193451@nixpkgs.nixlore.dev>
In-Reply-To: <47982.patch.fd3e4112feba@nixpkgs.nixlore.dev>
References: <47982@nixpkgs.nixlore.dev> <47982.patch.fd3e4112feba@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47982#discussion_r223193451
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/woeusb/default.nix b/pkgs/tools/misc/woeusb/default.nix
> @@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
>      # should be patched with a less useless default PATH, but for now
>      # we add everything we need manually.
>      wrapProgram "$out/bin/woeusb" \
> -      --set PATH '${stdenv.lib.makeBinPath [ coreutils dosfstools findutils gawk gnugrep grub2_light ncurses ntfs3g parted utillinux wget ]}'
> +      --set PATH '${stdenv.lib.makeBinPath [ coreutils dosfstools findutils gawk gnugrep grub2_light ncurses ntfs3g parted utillinux wget p7zip ]}'

I would prefer it if you make it clear in the expression that `p7zip` is an optional dependency. I don't mind it being enabled by default.

That would mean an `withWin7EfiSupport ? true` or something like that argument and using `++ lib.optionals withWin7EfiSupport [ p7zip ]` together with a comment explaining what you did in the PR message (what 7z is needed for) here.

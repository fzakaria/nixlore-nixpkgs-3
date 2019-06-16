From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 7.4.909 -> 8.1.1517
Date: Sun, 16 Jun 2019 22:10:06 +0000
Message-ID: <62934.rc294102406@nixpkgs.nixlore.dev>
In-Reply-To: <62934.rc294097068@nixpkgs.nixlore.dev>
References: <62934@nixpkgs.nixlore.dev> <62934.rc294097068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62934#discussion_r294102406
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vim/macvim.nix b/pkgs/applications/editors/vim/macvim.nix
> @@ -1,55 +1,73 @@
> [...]
> -    # Don't create custom icons.
> -    substituteInPlace src/MacVim/icons/Makefile --replace '$(MAKE) -C makeicns' ""
> -    substituteInPlace src/MacVim/icons/make_icons.py --replace "dont_create = False" "dont_create = True"
> -
> -    # Full path to xcodebuild
> -    substituteInPlace src/Makefile --replace "xcodebuild" "/usr/bin/xcodebuild"
> +    for nib in MainMenu Preferences; do
> +      /usr/bin/ibtool --compile src/MacVim/English.lproj/$nib.nib/keyedobjects.nib src/MacVim/English.lproj/$nib.nib

What version of macOS does Hydra run on, and what's the minimum version of macOS that Nix supports? `/usr/bin/ibtool` should exist on any version of macOS from the past few years at least. I suppose this could be `/usr/bin/xcrun ibtool` instead if we need to support a version of macOS that predates the introduction of the full set of build tools into `/usr/bin`.

From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] macvim: 7.4.909 -> 8.1.1517
Date: Sun, 16 Jun 2019 19:24:53 +0000
Message-ID: <62934.rc294097068@nixpkgs.nixlore.dev>
In-Reply-To: <62934.patch.95bfb9938fb0@nixpkgs.nixlore.dev>
References: <62934@nixpkgs.nixlore.dev> <62934.patch.95bfb9938fb0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62934#discussion_r294097068
X-GitHub-Login: matthewbauer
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

This could cause issues when /usr/bin/ibtool doesn't exist. Probably we should follow the Hydra builds to see. I think a ```darwin.ibtool``` might be useful to give a nice error message when this doesn't exist.

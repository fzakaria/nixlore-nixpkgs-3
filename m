From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Taffybar 1.0.0 broken in master
Date: Fri, 06 Apr 2018 22:46:47 +0000
Message-ID: <38531.c379404159@nixpkgs.nixlore.dev>
In-Reply-To: <38531@nixpkgs.nixlore.dev>
References: <38531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38531#issuecomment-379404159
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use the top two commits from here as a workaround:
https://github.com/averelld/nixpkgs/commits/taffybar-fixes (update: removed redundant compiler flag)

I didn't make a PR (anyone feel free), because of the auto-generated hackage-packages.nix, but there are several tiny problems:
 - gtk-traymanager on hackage was probably manually uploaded, it is simply missing an include from the corresponding git repo (and some whitespace errors), that is the patch file
 - there are deprecation-warnings which become errors (disabled via patch)
 - gtk3 is needed as system-package for pkg-config and the identically-named haskell package (see derivation changes with "system-gtk3")
 - taffybar needs a newer dbus (1_0_1)
 - taffybar has haddock errors (the comments need to precede the parameters directly), so i just disable haddock

However, this taffybar binary is tested and works :)

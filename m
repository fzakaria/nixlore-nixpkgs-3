From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: _CS_PATH aka $(getconf PATH) should end in default profile directory
Date: Tue, 30 Jul 2019 20:07:44 +0000
Message-ID: <65512.c516575806@nixpkgs.nixlore.dev>
In-Reply-To: <65512@nixpkgs.nixlore.dev>
References: <65512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65512#issuecomment-516575806
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * `/bin` and `/usr/bin` should be removed, as NixOS package management never puts anything there. These just have two extra symlinks to `sh` and `env` for compatibility with commonly used hashbang paths in scripts, and they are already found in `/run/current-system/sw/bin`. Anything else dropped in `/bin` or `/usr/bin` under the name of a standard utility would almost certainly be bogus.

NixOS doesn't but other systems might, so it is still necessary. For instance, you may want to use binaries built in Nixpkgs on a distro that's not NixOS.

> The default profile binaries directory /nix/var/nix/profiles/default/bin is not in it. This is a problem because the default NixOS installation (at least on the VirtualBox demo image) lacks several mandatory standard POSIX utilities, such as bc, file, vi, and probably more. The command recommended by the system's error message for a missing command to install a missing package foo is nix-env -iA nixos.foo. When this is done as root, the corresponding binaries are installed for all users in /nix/var/nix/profiles/default/bin. I realise it would be more correct to edit /etc/nixos/configuration.nix and rebuild the system to install these commands in /run/current-system/sw/bin instead, but nix-env -iA is much quicker/easier as well as recommended by the error message, so this will be route most admins will take to install missing standard utilities for their users. Therefore, the default profile binaries directory should be added to _CS_PATH – at the end, so it won't be possible to override any system default packages already present.

Yes, this seems like a good idea.  This is the patch that does it:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/glibc/fix_path_attribute_in_getconf.patch

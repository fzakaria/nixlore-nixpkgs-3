From: "ookhoi" <ookhoi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Nvidia Prime
Date: Thu, 18 Jan 2018 06:13:23 +0000
Message-ID: <33624.c358548344@nixpkgs.nixlore.dev>
In-Reply-To: <33624@nixpkgs.nixlore.dev>
References: <33624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33624#issuecomment-358548344
X-GitHub-Login: ookhoi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
cd /tmp/
git clone git://github.com/nixos/nixpkgs /tmp/nixpkgs
cd /tmp/nixpkgs
git fetch origin pull/33624/head:nvidia
git checkout nvidia
nixos-rebuild test
```

```
-{ config, pkgs, ... }:
+{ config, pkgs, options,... }:
 
[..]
 
+  # test nvidia optimus
+  nix.nixPath                                   = [ "nixpkgs=/tmp/nixpkgs" ] ++ options.nix.nixPath.default;
+  hardware.nvidiaOptimus.enable                 = true;
```

```
error: 
Failed assertions:
- Sessions (name: nvidia-optimus, session: none+i3), (name: display-manager, session: none+i3) are not in 
(use ‘--show-trace’ to show detailed location information)
```

I've tried several things, uncommenting `session = "none+i3";`, `driver = [ "nvidia" ];` and `services.xserver.displayManager.xdm.session = "none+i3";` but I keep getting the above error.

I'm sorry to say I don't really understand what it tries to tell me, or how to solve.

I do use Xwayland (for firefox and xterm (to be replaced with alacritty)) and would very much like to test your work on this setup. I do not have `services.xserver.enable = false;` (which defaults to `true`).

Can you give me a hint on how to proceed?

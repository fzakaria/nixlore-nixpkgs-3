From: "anderspapitto" <anderspapitto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace use of `which` with `command -v` in i3 scripts
Date: Sun, 01 Mar 2015 05:30:42 +0000
Message-ID: <6363.c76575215@nixpkgs.nixlore.dev>
In-Reply-To: <6363@nixpkgs.nixlore.dev>
References: <6363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6363#issuecomment-76575215
X-GitHub-Login: anderspapitto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The motivation for this patch is that when using i3, if the "which" package is not installed (at system or user level) the i3-sensible-\* programs will fail. As a result of this, the keybinding for "spawn a terminal" will have no effect, which is pretty confusing until you figure it out.

An alternative approach would be to make i3 depend on "which" at runtime. However I followed the lead of the linked patch in preferring to remove the dependency.

I have also since tested this patch. I am not sure how to have the systemwide services.xserver.windowManager use my local i3 definition, so instead I did this

 # built and installed my modified i3
nix-env -i i3 -f /path/to/my/nixpkgs/checkout/default.nix
 # uninstalled which
sudo sed -i 's/which/# which/' /etc/nixos/configuration.nix
sudo nixos-rebuild switch
 # tested that i3-sensible-terminal and family still work without which
i3-sensible-terminal
 # uninstalled my modified i3
nix-env -e i3
 # confirmed that i3-sensible-terminal now fails (without my patch)
i3-sensible-terminal

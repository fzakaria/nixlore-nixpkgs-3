From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide XFCE module for xfce-keyboard-shortcuts.xml
Date: Fri, 25 May 2018 20:46:32 +0000
Message-ID: <41025.c392181320@nixpkgs.nixlore.dev>
In-Reply-To: <41025@nixpkgs.nixlore.dev>
References: <41025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41025#issuecomment-392181320
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how to implement this while maintaining compatibility between Nix and NixOS. Having xfconf look in `/etc` is fine for NixOS, but not for Nix because that directory is outside it's jurisdiction.

Unless there's a way to tell `xfconf` at runtime which directory it's configuration files are at, the only thing I can think of is to identify which binary is reading for the directory (/etc/xdg/xfce4/xfconf) and build two variants of it:

1. The same binary as today (for Nix)
2. A binary which looks in `/etc/xdg/xfce4/xfconf` (for NixOS, under certain circumstances as described below)

Then, have a wrapper which looks to see if the configs are in `/etc/xdg/xfce4/xfconf`, which would happen if the module is used. If so, then use the "NixOS binary", otherwise use the "Nix binary". 

Essentially this avoid having two separate variants of XFCE4: the one we have today and another simply due to `xfconf` getting its configuration from a different location.

This is all assuming `xcfonf` cannot be provided the configuration directory at runtime. In this circumstance, another option is to patch `xfconf` so that we CAN provide the config directory at runtime.

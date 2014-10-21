From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fcitx not detecting the fcitx-anthy plugin
Date: Tue, 21 Oct 2014 13:02:35 +0000
Message-ID: <4550.c59923427@nixpkgs.nixlore.dev>
In-Reply-To: <4550@nixpkgs.nixlore.dev>
References: <4550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4550#issuecomment-59923427
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem with this is that fcitx and fcitx-anthy may not be installed through nix-env.

For instance, fcitx may be installed by writing it in `/etc/nixos/configuration.nix` and installing it with `nixos-rebuild switch`.  Then, fcitx-anthy may be installed through nix-env.  So `$HOME/.nix-profile/` will contain fctix-anthy, but fctix itself (and possibly other plugins) will be installed in `/run/current-system/sw/`.  You would need to point `FCITXDIR` to both `$HOME/.nix-profile/` and `/run/current-system/sw/` (which I don't think is possible).

But anyway, it seems like an anti-pattern to require the `$HOME/.nix-profile/` and `/run/current-system/sw/` paths to exist.  Are there other packages in Nix that require this?

It seems like the only way to do this would be to create a wrapper fcitx package?

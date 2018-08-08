From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/41] GNOME2 cleanup
Date: Wed, 08 Aug 2018 09:01:15 +0000
Message-ID: <44689.c411337617@nixpkgs.nixlore.dev>
In-Reply-To: <44689@nixpkgs.nixlore.dev>
References: <44689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44689#issuecomment-411337617
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44689&attempt_id=b971ef99-e00e-45fb-b740-126271731e2f)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.gnome-applets, gnome3.gnome-desktop, gnome3.gnome-flashback, gnome3.gnome-panel, gnome3.gnome-terminal, gnome3.metacity, xmonad_log_applet, xmonad_log_applet_mate

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

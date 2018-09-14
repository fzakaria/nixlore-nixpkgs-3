From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_flatpak:_0.99.3_=E2=86=92_1.0.2?=
Date: Fri, 14 Sep 2018 03:21:06 +0000
Message-ID: <46636.c421219042@nixpkgs.nixlore.dev>
In-Reply-To: <46636@nixpkgs.nixlore.dev>
References: <46636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46636#issuecomment-421219042
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46636&attempt_id=c6fa504a-30e6-4e70-895e-0f34df172aa8)

The following builds were skipped because they don't evaluate on x86_64-darwin: flatpak, flatpak-builder, ostree, pipewire, xdg-dbus-proxy, xdg-desktop-portal, xdg-desktop-portal-gtk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

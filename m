From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Gnome cleanup
Date: Sat, 25 Aug 2018 19:58:54 +0000
Message-ID: <45627.c415992997@nixpkgs.nixlore.dev>
In-Reply-To: <45627@nixpkgs.nixlore.dev>
References: <45627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45627#issuecomment-415992997
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45627&attempt_id=a895b691-891f-4ac0-b6dc-16f5b6cea2e9)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnome3.gnome-desktop, gnome3.gnome-keyring, modemmanager, pan, umockdev, xfce.xfce4-settings

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

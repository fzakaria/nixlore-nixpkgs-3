From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] deepin-wallpapers: init at 1.7.5; deepin-desktop-schemas: init at 3.2.18.7
Date: Sat, 13 Oct 2018 21:17:35 +0000
Message-ID: <48334.c429576013@nixpkgs.nixlore.dev>
In-Reply-To: <48334@nixpkgs.nixlore.dev>
References: <48334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48334#issuecomment-429576013
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48334&attempt_id=1f50a574-063e-4cb2-88c3-70156dd17e4f)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-wallpapers, deepin.deepin-desktop-schemas

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

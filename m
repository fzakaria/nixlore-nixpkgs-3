From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: update to fix nspawn containers
Date: Mon, 24 Sep 2018 08:58:32 +0000
Message-ID: <47264.c423912590@nixpkgs.nixlore.dev>
In-Reply-To: <47264@nixpkgs.nixlore.dev>
References: <47264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47264#issuecomment-423912590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47264&attempt_id=ea54f5f3-0ec6-4c29-b539-8a5c5279e08b)

The following builds were skipped because they don't evaluate on x86_64-darwin: systemd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] i7z: 0.27.2 -> 0.27.3, cleanup, various fixes, maintained fork, qt5
Date: Wed, 19 Sep 2018 19:33:37 +0000
Message-ID: <46910.c422930701@nixpkgs.nixlore.dev>
In-Reply-To: <46910@nixpkgs.nixlore.dev>
References: <46910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46910#issuecomment-422930701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46910&attempt_id=65d17d7f-e3d7-4f32-bc95-384ad0e566f9)

The following builds were skipped because they don't evaluate on aarch64-linux: i7z

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

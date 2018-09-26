From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] golden-cheetah: add desktop item and icon
Date: Wed, 26 Sep 2018 20:54:16 +0000
Message-ID: <47409.c424866274@nixpkgs.nixlore.dev>
In-Reply-To: <47409@nixpkgs.nixlore.dev>
References: <47409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47409#issuecomment-424866274
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47409&attempt_id=a1877b99-3d0f-47f7-83c2-ea14787f8061)

The following builds were skipped because they don't evaluate on x86_64-darwin: golden-cheetah

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

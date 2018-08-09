From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 4.2.8 -> 5.0.0
Date: Thu, 09 Aug 2018 00:41:22 +0000
Message-ID: <44784.c411599850@nixpkgs.nixlore.dev>
In-Reply-To: <44784@nixpkgs.nixlore.dev>
References: <44784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44784#issuecomment-411599850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44784&attempt_id=0d1f62d5-0460-4b26-b6f7-f5eca2e3f38e)

The following builds were skipped because they don't evaluate on x86_64-darwin: gramps

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

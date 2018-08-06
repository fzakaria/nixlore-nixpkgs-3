From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gwyddion, ripser: fix derivation name
Date: Mon, 06 Aug 2018 22:38:35 +0000
Message-ID: <44577.c410875001@nixpkgs.nixlore.dev>
In-Reply-To: <44577@nixpkgs.nixlore.dev>
References: <44577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44577#issuecomment-410875001
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44577&attempt_id=70ab8e0a-a5d9-4d1e-a732-43485eb7c981)

The following builds were skipped because they don't evaluate on x86_64-darwin: gwyddion, ripser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

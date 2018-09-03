From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: 0.9.1 -> 0.9.2
Date: Mon, 03 Sep 2018 19:36:21 +0000
Message-ID: <45977.c418182502@nixpkgs.nixlore.dev>
In-Reply-To: <45977@nixpkgs.nixlore.dev>
References: <45977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45977#issuecomment-418182502
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45977&attempt_id=fd7eb69c-15b5-47ab-bbcc-61378ed74037)

The following builds were skipped because they don't evaluate on x86_64-darwin: ddcutil

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

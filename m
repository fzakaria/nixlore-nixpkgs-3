From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swift-im: init at 4.0.2
Date: Sun, 20 May 2018 02:48:31 +0000
Message-ID: <40803.c390453668@nixpkgs.nixlore.dev>
In-Reply-To: <40803@nixpkgs.nixlore.dev>
References: <40803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40803#issuecomment-390453668
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40803&attempt_id=30620146-677e-40be-a235-f49646a23921)

The following builds were skipped because they don't evaluate on x86_64-darwin: libnatpmp, swift-im

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

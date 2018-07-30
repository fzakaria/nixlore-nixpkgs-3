From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mopidy-Iris: 3.21.3 -> 3.23.0
Date: Mon, 30 Jul 2018 14:29:14 +0000
Message-ID: <43878.c408883386@nixpkgs.nixlore.dev>
In-Reply-To: <43878@nixpkgs.nixlore.dev>
References: <43878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43878#issuecomment-408883386
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43878&attempt_id=4f5167d0-dbd4-47ed-9656-763902a8d6e8)

The following builds were skipped because they don't evaluate on x86_64-darwin: mopidy-iris

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

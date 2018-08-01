From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] openmw: update hash missed in update to 0.43.0
Date: Wed, 01 Aug 2018 04:05:48 +0000
Message-ID: <44285.c409442590@nixpkgs.nixlore.dev>
In-Reply-To: <44285@nixpkgs.nixlore.dev>
References: <44285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44285#issuecomment-409442590
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44285&attempt_id=02b404e3-6fb8-4160-969c-7facd6e9b227)

The following builds were skipped because they don't evaluate on x86_64-darwin: openmw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

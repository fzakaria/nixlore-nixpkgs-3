From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quazip: 0.7.3 -> 0.7.4
Date: Wed, 25 Apr 2018 18:40:47 +0000
Message-ID: <39501.c384392080@nixpkgs.nixlore.dev>
In-Reply-To: <39501@nixpkgs.nixlore.dev>
References: <39501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39501#issuecomment-384392080
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39501&attempt_id=5b44fbc5-5b71-4eba-92d3-556cc8b1d7d4)

The following builds were skipped because they don't evaluate on x86_64-darwin: tomahawk, qmapshack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

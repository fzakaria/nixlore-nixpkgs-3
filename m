From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qmapshack: 1.11.1 -> 1.12.0
Date: Wed, 05 Sep 2018 02:56:59 +0000
Message-ID: <46084.c418583514@nixpkgs.nixlore.dev>
In-Reply-To: <46084@nixpkgs.nixlore.dev>
References: <46084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46084#issuecomment-418583514
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46084&attempt_id=c69e7e9a-f04c-402f-b1a1-3149bcd4ee31)

The following builds were skipped because they don't evaluate on x86_64-darwin: qmapshack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

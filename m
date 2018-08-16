From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spoofer: 1.3.2 -> 1.3.3
Date: Thu, 16 Aug 2018 19:41:39 +0000
Message-ID: <45138.c413661757@nixpkgs.nixlore.dev>
In-Reply-To: <45138@nixpkgs.nixlore.dev>
References: <45138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45138#issuecomment-413661757
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45138&attempt_id=f3f3a84b-c215-4336-996d-f949f04c1d56)

The following builds were skipped because they don't evaluate on x86_64-darwin: spoofer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atom: 1.27.2 -> 1.28.0
Date: Sat, 23 Jun 2018 11:55:17 +0000
Message-ID: <42425.c399671144@nixpkgs.nixlore.dev>
In-Reply-To: <42425@nixpkgs.nixlore.dev>
References: <42425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42425#issuecomment-399671144
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42425&attempt_id=89ff7bc4-9a8b-4be1-a3a2-41f1d205ecb2)

The following builds were skipped because they don't evaluate on x86_64-darwin: atom

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman: 2.1.24 -> 2.1.29
Date: Sun, 14 Oct 2018 12:34:16 +0000
Message-ID: <48396.c429622798@nixpkgs.nixlore.dev>
In-Reply-To: <48396@nixpkgs.nixlore.dev>
References: <48396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48396#issuecomment-429622798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48396&attempt_id=ae2b6fa3-2997-4d3e-b2f4-6ff48107defb)

The following builds were skipped because they don't evaluate on x86_64-darwin: mailman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

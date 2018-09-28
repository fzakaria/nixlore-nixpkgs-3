From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gixy: 0.1.9 -> 0.1.20
Date: Fri, 28 Sep 2018 21:18:17 +0000
Message-ID: <47497.c425568952@nixpkgs.nixlore.dev>
In-Reply-To: <47497@nixpkgs.nixlore.dev>
References: <47497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47497#issuecomment-425568952
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47497&attempt_id=62193679-1af5-4c04-b1f8-ac94c2c977a2)

The following builds were skipped because they don't evaluate on x86_64-darwin: gixy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

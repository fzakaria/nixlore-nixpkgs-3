From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.9.20 -> 1.9.21
Date: Fri, 07 Sep 2018 02:49:54 +0000
Message-ID: <46265.c419304710@nixpkgs.nixlore.dev>
In-Reply-To: <46265@nixpkgs.nixlore.dev>
References: <46265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46265#issuecomment-419304710
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46265&attempt_id=6b78d745-9b5d-4397-921f-9336b222f11d)

The following builds were skipped because they don't evaluate on x86_64-darwin: ibus-engines.table

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

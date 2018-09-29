From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sbsigntool: 0.5 -> 0.9.1
Date: Sat, 29 Sep 2018 01:57:16 +0000
Message-ID: <47349.c425606627@nixpkgs.nixlore.dev>
In-Reply-To: <47349@nixpkgs.nixlore.dev>
References: <47349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47349#issuecomment-425606627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47349&attempt_id=6bd9b9f0-c1e6-4629-a647-33a6b9c907d8)

The following builds were skipped because they don't evaluate on aarch64-linux: sbsigntool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

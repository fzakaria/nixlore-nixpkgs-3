From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.x509-system: Override based on the host, not target platform for 18.09
Date: Fri, 21 Sep 2018 02:03:31 +0000
Message-ID: <47097.c423390210@nixpkgs.nixlore.dev>
In-Reply-To: <47097@nixpkgs.nixlore.dev>
References: <47097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47097#issuecomment-423390210
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47097&attempt_id=42da0c55-d91f-4661-ab63-2298d1ab309c)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.x509-system

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

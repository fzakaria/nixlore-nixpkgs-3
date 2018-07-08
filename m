From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cfr: 0.130 -> 0.132
Date: Sun, 08 Jul 2018 11:16:49 +0000
Message-ID: <43215.c403280463@nixpkgs.nixlore.dev>
In-Reply-To: <43215@nixpkgs.nixlore.dev>
References: <43215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43215#issuecomment-403280463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43215&attempt_id=2a916598-e469-4cba-bc7c-96ad570ee8f9)

The following builds were skipped because they don't evaluate on aarch64-linux: cfr

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

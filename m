From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slimserver: Relax audio scan dependency
Date: Mon, 01 Oct 2018 21:54:45 +0000
Message-ID: <47029.c426076818@nixpkgs.nixlore.dev>
In-Reply-To: <47029@nixpkgs.nixlore.dev>
References: <47029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47029#issuecomment-426076818
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47029&attempt_id=f0525598-558c-42c6-83cd-535e3e62bc26)

The following builds were skipped because they don't evaluate on aarch64-linux: slimserver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

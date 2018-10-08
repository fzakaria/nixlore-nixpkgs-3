From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: 1.38.4 -> 1.38.6
Date: Mon, 08 Oct 2018 17:47:29 +0000
Message-ID: <47779.c427922133@nixpkgs.nixlore.dev>
In-Reply-To: <47779@nixpkgs.nixlore.dev>
References: <47779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47779#issuecomment-427922133
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47779&attempt_id=3dd4f37d-6d01-43df-a819-982f3902872c)

The following builds were skipped because they don't evaluate on aarch64-linux: libguestfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

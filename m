From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] telepresence: 0.85 -> 0.93
Date: Sat, 06 Oct 2018 11:54:36 +0000
Message-ID: <47966.c427567978@nixpkgs.nixlore.dev>
In-Reply-To: <47966@nixpkgs.nixlore.dev>
References: <47966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47966#issuecomment-427567978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47966&attempt_id=0ac8dfdb-138b-4da1-817b-d7864d09d558)

The following builds were skipped because they don't evaluate on aarch64-linux: telepresence

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Grub: default is signed int. Fixes #42152
Date: Tue, 19 Jun 2018 09:29:31 +0000
Message-ID: <42211.c398336131@nixpkgs.nixlore.dev>
In-Reply-To: <42211@nixpkgs.nixlore.dev>
References: <42211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42211#issuecomment-398336131
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42211&attempt_id=519a5dc4-2535-4c28-b7e0-0809e9da3d41)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.boot.biosUsb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

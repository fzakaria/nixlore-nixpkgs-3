From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlitebrowser: fix build
Date: Wed, 04 Jul 2018 22:41:50 +0000
Message-ID: <43047.c402568254@nixpkgs.nixlore.dev>
In-Reply-To: <43047@nixpkgs.nixlore.dev>
References: <43047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43047#issuecomment-402568254
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43047&attempt_id=6f85bbdc-be67-4e9e-ae0b-84b2f34293ed)

The following builds were skipped because they don't evaluate on aarch64-linux: sqlitebrowser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

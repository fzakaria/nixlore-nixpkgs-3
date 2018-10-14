From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP][18.09] fwupd: Fix daemon config not being found
Date: Sun, 14 Oct 2018 18:23:29 +0000
Message-ID: <48430.c429649614@nixpkgs.nixlore.dev>
In-Reply-To: <48430@nixpkgs.nixlore.dev>
References: <48430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48430#issuecomment-429649614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48430&attempt_id=18255d5f-2a79-4aaa-8e07-42bb6716b99c)

The following builds were skipped because they don't evaluate on aarch64-linux: fwupd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

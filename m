From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opengrok: 0.12.1.5 -> 1.0
Date: Tue, 13 Nov 2018 23:02:08 +0000
Message-ID: <50334.c438471663@nixpkgs.nixlore.dev>
In-Reply-To: <50334@nixpkgs.nixlore.dev>
References: <50334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50334#issuecomment-438471663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50334&attempt_id=e68a5f16-0711-4f6c-9728-53d47cdabd9c)

The following builds were skipped because they don't evaluate on aarch64-linux: opengrok

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

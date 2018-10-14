From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] global-platform-pro: 0.3.10-rc11 -> 18.09.14
Date: Sun, 14 Oct 2018 15:53:54 +0000
Message-ID: <48421.c429637682@nixpkgs.nixlore.dev>
In-Reply-To: <48421@nixpkgs.nixlore.dev>
References: <48421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48421#issuecomment-429637682
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48421&attempt_id=79574d37-d141-4c01-affb-4825a21aeeb7)

The following builds were skipped because they don't evaluate on aarch64-linux: global-platform-pro

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

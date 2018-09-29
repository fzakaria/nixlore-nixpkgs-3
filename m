From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-fresh: 6.1.1.2 -> 6.1.2.1
Date: Sat, 29 Sep 2018 18:02:10 +0000
Message-ID: <47530.c425664285@nixpkgs.nixlore.dev>
In-Reply-To: <47530@nixpkgs.nixlore.dev>
References: <47530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47530#issuecomment-425664285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47530&attempt_id=4dcc3f5a-894f-47a6-a1cf-70af40bc77d5)

The following builds were skipped because they don't evaluate on aarch64-linux: libreoffice-fresh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

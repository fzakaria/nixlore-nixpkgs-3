From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libreoffice-fresh: 6.1.1.2 -> 6.1.2.1
Date: Sat, 29 Sep 2018 18:02:10 +0000
Message-ID: <47530.c425664286@nixpkgs.nixlore.dev>
In-Reply-To: <47530@nixpkgs.nixlore.dev>
References: <47530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47530#issuecomment-425664286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47530&attempt_id=7305d9af-612c-42e9-abe5-06a0f404772b)

The following builds were skipped because they don't evaluate on x86_64-darwin: libreoffice-fresh

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

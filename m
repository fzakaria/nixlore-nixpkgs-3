From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix hydron service, update hydron and meguca
Date: Thu, 16 Aug 2018 06:46:04 +0000
Message-ID: <45098.c413443079@nixpkgs.nixlore.dev>
In-Reply-To: <45098@nixpkgs.nixlore.dev>
References: <45098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45098#issuecomment-413443079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45098&attempt_id=fe2d5957-cfdf-49ed-8d0a-f99bba39645d)

The following builds were skipped because they don't evaluate on aarch64-linux: meguca

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

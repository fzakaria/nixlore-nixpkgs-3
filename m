From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlc: Fixes build with fribidi version 1.0
Date: Mon, 18 Jun 2018 10:02:10 +0000
Message-ID: <42130.c398004697@nixpkgs.nixlore.dev>
In-Reply-To: <42130@nixpkgs.nixlore.dev>
References: <42130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42130#issuecomment-398004697
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42130&attempt_id=cfb4e34d-1cd9-4963-b75f-7dea7b10a554)

The following builds were skipped because they don't evaluate on x86_64-darwin: vlc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

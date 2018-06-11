From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mendeley: 1.18 -> 1.19.1
Date: Mon, 11 Jun 2018 16:15:53 +0000
Message-ID: <41848.c396299940@nixpkgs.nixlore.dev>
In-Reply-To: <41848@nixpkgs.nixlore.dev>
References: <41848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41848#issuecomment-396299940
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41848&attempt_id=6fb3ee96-1d06-4400-a24f-d788d786b1eb)

The following builds were skipped because they don't evaluate on aarch64-linux: mendeley

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

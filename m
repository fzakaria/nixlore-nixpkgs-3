From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg1orig: 1.4.22 -> 1.4.23
Date: Thu, 14 Jun 2018 15:05:03 +0000
Message-ID: <42015.c397328820@nixpkgs.nixlore.dev>
In-Reply-To: <42015@nixpkgs.nixlore.dev>
References: <42015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42015#issuecomment-397328820
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42015&attempt_id=5e07c703-aed2-419a-b0e8-d3a0d1777ac3)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnupg1orig

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

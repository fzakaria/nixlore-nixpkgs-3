From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] s3backer: 1.4.3 -> 1.5.0
Date: Thu, 14 Jun 2018 04:21:22 +0000
Message-ID: <41959.c397165987@nixpkgs.nixlore.dev>
In-Reply-To: <41959@nixpkgs.nixlore.dev>
References: <41959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41959#issuecomment-397165987
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41959&attempt_id=96a7f36a-ec5d-4b8d-b796-45c4f8c3da5e)

The following builds were skipped because they don't evaluate on x86_64-darwin: s3backer

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

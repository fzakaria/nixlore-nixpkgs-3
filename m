From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ethtool: 4.17 -> 4.18
Date: Fri, 31 Aug 2018 14:34:20 +0000
Message-ID: <45833.c417683257@nixpkgs.nixlore.dev>
In-Reply-To: <45833@nixpkgs.nixlore.dev>
References: <45833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45833#issuecomment-417683257
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45833&attempt_id=2a732fa5-0215-41a5-b24a-39a666ead3d1)

The following builds were skipped because they don't evaluate on x86_64-darwin: networkmanager, rdma-core

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enlightenment: 0.22.2 -> 0.22.3
Date: Tue, 27 Mar 2018 17:07:24 +0000
Message-ID: <37916.c376601645@nixpkgs.nixlore.dev>
In-Reply-To: <37916@nixpkgs.nixlore.dev>
References: <37916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37916#issuecomment-376601645
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37916&attempt_id=0fd4de32-4099-4775-8e69-e1850e832bd8)

The following builds were skipped because they don't evaluate on x86_64-darwin: enlightenment

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

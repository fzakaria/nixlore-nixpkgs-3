From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyslurm: 20180604 -> 20180811
Date: Fri, 07 Sep 2018 06:24:28 +0000
Message-ID: <46187.c419335999@nixpkgs.nixlore.dev>
In-Reply-To: <46187@nixpkgs.nixlore.dev>
References: <46187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46187#issuecomment-419335999
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46187&attempt_id=4459a135-e23c-44a3-bc98-7d4dd0347fd8)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.pyslurm, python36Packages.pyslurm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

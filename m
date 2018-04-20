From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.vulkan: Fix dependency for vulkan
Date: Fri, 20 Apr 2018 15:52:09 +0000
Message-ID: <39163.c383140006@nixpkgs.nixlore.dev>
In-Reply-To: <39163@nixpkgs.nixlore.dev>
References: <39163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39163#issuecomment-383140006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39163&attempt_id=c4718dd0-7641-4aa9-8e0a-3fec41c792f3)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.vulkan

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

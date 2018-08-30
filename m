From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: 0.4.0 -> 0.4.1
Date: Thu, 30 Aug 2018 09:01:17 +0000
Message-ID: <45773.c417244827@nixpkgs.nixlore.dev>
In-Reply-To: <45773@nixpkgs.nixlore.dev>
References: <45773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45773#issuecomment-417244827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45773&attempt_id=af631df1-81e3-4df8-8ce5-28b5f0ab481f)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.pytorch, python27Packages.pytorch, python36Packages.torchvision, python27Packages.torchvision

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

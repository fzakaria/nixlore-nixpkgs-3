From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.keyutils: fix build
Date: Wed, 04 Jul 2018 22:29:29 +0000
Message-ID: <42950.c402567243@nixpkgs.nixlore.dev>
In-Reply-To: <42950@nixpkgs.nixlore.dev>
References: <42950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42950#issuecomment-402567243
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42950&attempt_id=c8672404-9874-4420-874a-71990a0b5320)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.keyutils, python36Packages.keyutils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

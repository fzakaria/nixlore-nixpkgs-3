From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openmpi: 3.1.0->3.1.2
Date: Wed, 26 Sep 2018 22:00:04 +0000
Message-ID: <46007.c424883975@nixpkgs.nixlore.dev>
In-Reply-To: <46007@nixpkgs.nixlore.dev>
References: <46007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46007#issuecomment-424883975
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46007&attempt_id=8cb666b3-8bb4-4a5c-9535-ca70f3fd7b91)

The following builds were skipped because they don't evaluate on aarch64-linux: python36Packages.mpi4py

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

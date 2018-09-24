From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.google-compute-engine: fix build
Date: Mon, 24 Sep 2018 13:36:41 +0000
Message-ID: <47267.c423976881@nixpkgs.nixlore.dev>
In-Reply-To: <47267@nixpkgs.nixlore.dev>
References: <47267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47267#issuecomment-423976881
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47267&attempt_id=24e3f2fd-6817-4af3-8302-43bb02132020)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.google-compute-engine, python36Packages.google-compute-engine, google-compute-engine

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

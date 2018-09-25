From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ghc, ghcjs: Get rid of extraneous alex, happy, and hscolour args for 18.09
Date: Tue, 25 Sep 2018 00:27:40 +0000
Message-ID: <47304.c424167978@nixpkgs.nixlore.dev>
In-Reply-To: <47304@nixpkgs.nixlore.dev>
References: <47304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47304#issuecomment-424167978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47304&attempt_id=47358368-bbe9-4ffa-b6ee-341c931aa3f1)

The following builds were skipped because they don't evaluate on aarch64-linux: ghc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

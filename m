From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] haskellPackages.tensorflow-mnist-input-data: fetch
Date: Wed, 05 Sep 2018 15:33:53 +0000
Message-ID: <46103.c418775790@nixpkgs.nixlore.dev>
In-Reply-To: <46103@nixpkgs.nixlore.dev>
References: <46103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46103#issuecomment-418775790
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46103&attempt_id=08d88166-816c-4db0-aaa3-80d298bdded4)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.tensorflow-mnist-input-data

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

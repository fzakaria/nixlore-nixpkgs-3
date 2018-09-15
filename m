From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cni-plugins: 0.7.1 -> 0.7.3
Date: Sat, 15 Sep 2018 14:24:20 +0000
Message-ID: <46698.c421578266@nixpkgs.nixlore.dev>
In-Reply-To: <46698@nixpkgs.nixlore.dev>
References: <46698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46698#issuecomment-421578266
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46698&attempt_id=eb7d3223-ebe9-4a80-98de-2cdfcc895176)

The following builds were skipped because they don't evaluate on aarch64-linux: cni-plugins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

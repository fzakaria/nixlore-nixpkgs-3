From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libre: 0.5.7 -> 0.5.8
Date: Tue, 24 Apr 2018 19:08:54 +0000
Message-ID: <39419.c384046120@nixpkgs.nixlore.dev>
In-Reply-To: <39419@nixpkgs.nixlore.dev>
References: <39419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39419#issuecomment-384046120
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39419&attempt_id=5962fddb-00b7-4139-8798-aa61f76d3d25)

The following builds were skipped because they don't evaluate on x86_64-darwin: libre

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

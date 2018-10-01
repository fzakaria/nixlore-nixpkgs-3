From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvtop: use version-independent libnvidia-ml.so symlink (backport)
Date: Mon, 01 Oct 2018 22:18:15 +0000
Message-ID: <47629.c426082978@nixpkgs.nixlore.dev>
In-Reply-To: <47629@nixpkgs.nixlore.dev>
References: <47629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47629#issuecomment-426082978
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47629&attempt_id=b24c36c3-92b3-426a-bb60-faeb99648260)

The following builds were skipped because they don't evaluate on x86_64-darwin: nvtop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

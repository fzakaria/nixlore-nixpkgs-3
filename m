From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dragonfly-reverb: init at 0.9.1
Date: Tue, 24 Apr 2018 09:44:33 +0000
Message-ID: <38806.c383870967@nixpkgs.nixlore.dev>
In-Reply-To: <38806@nixpkgs.nixlore.dev>
References: <38806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38806#issuecomment-383870967
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38806&attempt_id=1c0fe8f4-ff2e-4bdf-acfd-4dabdc008a74)

The following builds were skipped because they don't evaluate on x86_64-darwin: dragonfly-reverb

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

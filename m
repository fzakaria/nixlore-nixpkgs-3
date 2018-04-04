From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firmware-linux-nonfree: Update SHA and add rev to prevent breakage
Date: Wed, 04 Apr 2018 14:56:56 +0000
Message-ID: <38436.c378630311@nixpkgs.nixlore.dev>
In-Reply-To: <38436@nixpkgs.nixlore.dev>
References: <38436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38436#issuecomment-378630311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38436&attempt_id=83e5de8e-bb52-4d56-8973-add57f3603ef)

The following builds were skipped because they don't evaluate on x86_64-darwin: firmwareLinuxNonfree, microcodeAmd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

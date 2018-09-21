From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afflib: 3.7.16 -> 3.7.17
Date: Fri, 21 Sep 2018 05:51:55 +0000
Message-ID: <47090.c423421276@nixpkgs.nixlore.dev>
In-Reply-To: <47090@nixpkgs.nixlore.dev>
References: <47090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47090#issuecomment-423421276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47090&attempt_id=e2d1402e-a334-481b-9271-35ab0f15543b)

The following builds were skipped because they don't evaluate on x86_64-darwin: sleuthkit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

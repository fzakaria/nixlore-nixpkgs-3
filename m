From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flash: 30.0.0.134 -> 30.0.0.154
Date: Thu, 16 Aug 2018 05:13:08 +0000
Message-ID: <45100.c413428012@nixpkgs.nixlore.dev>
In-Reply-To: <45100@nixpkgs.nixlore.dev>
References: <45100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45100#issuecomment-413428012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45100&attempt_id=98e9a0b2-2724-4b0b-ad8e-19bd77e56206)

The following builds were skipped because they don't evaluate on aarch64-linux: pkgs.flashplayer, pkgsi686Linux.flashplayer, pkgs.flashplayer-standalone, pkgs.flashplayer-standalone-debugger

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaLib: 1.1.5 -> 1.1.6
Date: Sun, 08 Apr 2018 06:23:24 +0000
Message-ID: <38591.c379524258@nixpkgs.nixlore.dev>
In-Reply-To: <38591@nixpkgs.nixlore.dev>
References: <38591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38591#issuecomment-379524258
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38591&attempt_id=6a1c702f-5313-43e7-b99d-339cd282d804)

The following builds were skipped because they don't evaluate on x86_64-darwin: alsaLib

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

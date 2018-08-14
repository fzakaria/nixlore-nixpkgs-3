From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libimobiledevice updates
Date: Tue, 14 Aug 2018 12:37:01 +0000
Message-ID: <44966.c412856772@nixpkgs.nixlore.dev>
In-Reply-To: <44966@nixpkgs.nixlore.dev>
References: <44966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44966#issuecomment-412856772
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44966&attempt_id=f23dd828-266b-45b7-9bce-6c84ed92518c)

The following builds were skipped because they don't evaluate on x86_64-darwin: usbmuxd, libusbmuxd, libimobiledevice, ifuse, gtkpod

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

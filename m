From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: 2.18 -> 2.19
Date: Fri, 17 Aug 2018 06:16:25 +0000
Message-ID: <45193.c413768655@nixpkgs.nixlore.dev>
In-Reply-To: <45193@nixpkgs.nixlore.dev>
References: <45193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45193#issuecomment-413768655
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45193&attempt_id=918a7290-6c91-43cc-a642-f9eff0d6a667)

The following builds were skipped because they don't evaluate on x86_64-darwin: libblockdev

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

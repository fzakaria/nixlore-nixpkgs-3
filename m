From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyx: Fixes building with Qt5.11
Date: Sun, 17 Jun 2018 11:19:24 +0000
Message-ID: <42126.c397871900@nixpkgs.nixlore.dev>
In-Reply-To: <42126@nixpkgs.nixlore.dev>
References: <42126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42126#issuecomment-397871900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42126&attempt_id=27a9012a-f4d0-4bf1-9a15-a79359c54627)

The following builds were skipped because they don't evaluate on x86_64-darwin: lyx

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.8 -> 0.5.9
Date: Tue, 24 Apr 2018 22:51:11 +0000
Message-ID: <39450.c384104346@nixpkgs.nixlore.dev>
In-Reply-To: <39450@nixpkgs.nixlore.dev>
References: <39450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39450#issuecomment-384104346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39450&attempt_id=a784d015-8c15-47ad-84f8-f1edaf69bab4)

The following builds were skipped because they don't evaluate on x86_64-darwin: baresip

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

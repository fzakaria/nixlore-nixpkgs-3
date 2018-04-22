From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slstatus: unstable-2018-03-21 -> unstable-2018-04-16
Date: Sun, 22 Apr 2018 15:05:45 +0000
Message-ID: <39145.c383388026@nixpkgs.nixlore.dev>
In-Reply-To: <39145@nixpkgs.nixlore.dev>
References: <39145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39145#issuecomment-383388026
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39145&attempt_id=5c8a0218-b1b1-4d8c-b536-f680d6bcb113)

The following builds were skipped because they don't evaluate on x86_64-darwin: slstatus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

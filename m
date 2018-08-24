From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setbfree: 0.8.7 -> 0.8.8
Date: Fri, 24 Aug 2018 03:29:18 +0000
Message-ID: <45537.c415640360@nixpkgs.nixlore.dev>
In-Reply-To: <45537@nixpkgs.nixlore.dev>
References: <45537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45537#issuecomment-415640360
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45537&attempt_id=2505ba8d-dc8c-4752-b536-e62cd96f8f31)

The following builds were skipped because they don't evaluate on x86_64-darwin: setbfree

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

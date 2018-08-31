From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bro: 2.5.4 -> 2.5.5
Date: Fri, 31 Aug 2018 05:34:54 +0000
Message-ID: <45844.c417556767@nixpkgs.nixlore.dev>
In-Reply-To: <45844@nixpkgs.nixlore.dev>
References: <45844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45844#issuecomment-417556767
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45844&attempt_id=92f32144-4e33-4d8e-a941-e457dc3e14a1)

The following builds were skipped because they don't evaluate on x86_64-darwin: bro

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

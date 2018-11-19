From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f3: 7.0 -> 7.1
Date: Mon, 19 Nov 2018 19:17:47 +0000
Message-ID: <50764.c440009734@nixpkgs.nixlore.dev>
In-Reply-To: <50764@nixpkgs.nixlore.dev>
References: <50764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50764#issuecomment-440009734
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50764&attempt_id=68ac4a51-0bba-4ba0-b25f-0708d68eddb6)

The following builds were skipped because they don't evaluate on x86_64-darwin: f3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

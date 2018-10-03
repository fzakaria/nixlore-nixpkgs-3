From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnucash: 3.2 -> 3.3
Date: Wed, 03 Oct 2018 18:37:31 +0000
Message-ID: <47791.c426749346@nixpkgs.nixlore.dev>
In-Reply-To: <47791@nixpkgs.nixlore.dev>
References: <47791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47791#issuecomment-426749346
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47791&attempt_id=4b29fa6c-af38-4331-b4c9-1d12e2c44acd)

The following builds were skipped because they don't evaluate on x86_64-darwin: gnucash

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

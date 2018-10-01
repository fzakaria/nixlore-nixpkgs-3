From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: use default patchelf, "fixes" nacl_helper crashing.
Date: Mon, 01 Oct 2018 19:10:16 +0000
Message-ID: <47612.c426027021@nixpkgs.nixlore.dev>
In-Reply-To: <47612@nixpkgs.nixlore.dev>
References: <47612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47612#issuecomment-426027021
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47612&attempt_id=ca9257f9-db0f-44a2-9c3b-b5efb6d65317)

The following builds were skipped because they don't evaluate on x86_64-darwin: google-chrome

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

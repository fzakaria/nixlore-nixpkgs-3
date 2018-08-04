From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch spotify from snapcraft
Date: Sat, 04 Aug 2018 13:32:26 +0000
Message-ID: <44123.c410449768@nixpkgs.nixlore.dev>
In-Reply-To: <44123@nixpkgs.nixlore.dev>
References: <44123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44123#issuecomment-410449768
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44123&attempt_id=39a63a87-895e-458f-b4f8-dca444ae93eb)

The following builds were skipped because they don't evaluate on aarch64-linux: spotify

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

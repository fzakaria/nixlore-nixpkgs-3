From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fetch spotify from snapcraft
Date: Thu, 26 Jul 2018 13:08:10 +0000
Message-ID: <44123.c408091177@nixpkgs.nixlore.dev>
In-Reply-To: <44123@nixpkgs.nixlore.dev>
References: <44123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44123#issuecomment-408091177
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44123&attempt_id=80a4e471-6dbf-4f77-81b0-e1a91fa1f24a)

The following builds were skipped because they don't evaluate on x86_64-darwin: spotify

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

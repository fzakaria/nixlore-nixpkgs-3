From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] languagetool: 4.2 -> 4.3
Date: Wed, 03 Oct 2018 16:56:42 +0000
Message-ID: <47777.c426714101@nixpkgs.nixlore.dev>
In-Reply-To: <47777@nixpkgs.nixlore.dev>
References: <47777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47777#issuecomment-426714101
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47777&attempt_id=ca4394ae-4b75-4c9f-99b5-1d69368abfc4)

The following builds were skipped because they don't evaluate on aarch64-linux: languagetool

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

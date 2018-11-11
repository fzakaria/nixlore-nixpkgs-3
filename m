From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gocr: 0.51 -> 0.52
Date: Sun, 11 Nov 2018 12:30:18 +0000
Message-ID: <50095.c437666276@nixpkgs.nixlore.dev>
In-Reply-To: <50095@nixpkgs.nixlore.dev>
References: <50095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50095#issuecomment-437666276
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50095&attempt_id=7746f8fe-852c-418e-b64d-5b7edeefd9c9)

The following builds were skipped because they don't evaluate on x86_64-darwin: pyload

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

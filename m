From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.2.3 -> 1.2.4
Date: Thu, 04 Oct 2018 06:15:17 +0000
Message-ID: <47849.c426897700@nixpkgs.nixlore.dev>
In-Reply-To: <47849@nixpkgs.nixlore.dev>
References: <47849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47849#issuecomment-426897700
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47849&attempt_id=881a99a3-ea9c-4044-baa0-b604e7628c7f)

The following builds were skipped because they don't evaluate on x86_64-darwin: bfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

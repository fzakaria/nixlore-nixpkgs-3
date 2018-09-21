From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chrony: 3.3 -> 3.4
Date: Fri, 21 Sep 2018 00:56:32 +0000
Message-ID: <47089.c423380044@nixpkgs.nixlore.dev>
In-Reply-To: <47089@nixpkgs.nixlore.dev>
References: <47089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47089#issuecomment-423380044
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47089&attempt_id=9aea1b80-086d-4d61-9d19-6bb54a9675ec)

The following builds were skipped because they don't evaluate on x86_64-darwin: chrony

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

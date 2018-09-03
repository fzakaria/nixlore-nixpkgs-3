From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gede: 2.6.1 -> 2.10.9
Date: Mon, 03 Sep 2018 21:22:31 +0000
Message-ID: <45995.c418194468@nixpkgs.nixlore.dev>
In-Reply-To: <45995@nixpkgs.nixlore.dev>
References: <45995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45995#issuecomment-418194468
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45995&attempt_id=dbae5994-17c2-472b-b7bc-7b991df5e8d0)

The following builds were skipped because they don't evaluate on x86_64-darwin: gede

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

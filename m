From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: 0.2.0 -> 0.2.1
Date: Mon, 27 Aug 2018 21:20:13 +0000
Message-ID: <45684.c416372538@nixpkgs.nixlore.dev>
In-Reply-To: <45684@nixpkgs.nixlore.dev>
References: <45684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45684#issuecomment-416372538
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45684&attempt_id=9c71c7f3-c02e-4164-b19b-dafcd6cb4d76)

The following builds were skipped because they don't evaluate on aarch64-linux: mint

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

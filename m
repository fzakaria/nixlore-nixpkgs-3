From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mint: 0.2.0 -> 0.2.1
Date: Mon, 27 Aug 2018 21:24:21 +0000
Message-ID: <45684.c416373793@nixpkgs.nixlore.dev>
In-Reply-To: <45684@nixpkgs.nixlore.dev>
References: <45684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45684#issuecomment-416373793
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45684&attempt_id=8d404025-9826-4c9f-a79b-36d47e24ec46)

The following builds were skipped because they don't evaluate on x86_64-darwin: mint

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

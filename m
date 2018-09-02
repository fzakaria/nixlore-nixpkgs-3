From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] FreeOrion 0.4.7.1 -> 0.4.8
Date: Sun, 02 Sep 2018 19:11:23 +0000
Message-ID: <45943.c417953165@nixpkgs.nixlore.dev>
In-Reply-To: <45943@nixpkgs.nixlore.dev>
References: <45943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45943#issuecomment-417953165
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45943&attempt_id=7a34efb7-25ad-4c0c-8c72-1e44e28f949c)

The following builds were skipped because they don't evaluate on x86_64-darwin: freeorion

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

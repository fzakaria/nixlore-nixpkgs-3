From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups-filters: 1.20.3 -> 1.20.4
Date: Wed, 18 Jul 2018 23:17:55 +0000
Message-ID: <43780.c406103381@nixpkgs.nixlore.dev>
In-Reply-To: <43780@nixpkgs.nixlore.dev>
References: <43780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43780#issuecomment-406103381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43780&attempt_id=fc543aa4-0fcf-4137-9ba0-16dd83b15b5f)

The following builds were skipped because they don't evaluate on x86_64-darwin: cups-filters

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

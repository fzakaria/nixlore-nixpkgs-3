From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kipi-plugins: 5.2.0 -> 5.9.0
Date: Fri, 07 Sep 2018 02:41:30 +0000
Message-ID: <46264.c419303057@nixpkgs.nixlore.dev>
In-Reply-To: <46264@nixpkgs.nixlore.dev>
References: <46264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46264#issuecomment-419303057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46264&attempt_id=a3fa3718-bf7b-4a37-9c65-b91c24be57ad)

The following builds were skipped because they don't evaluate on x86_64-darwin: kipi-plugins

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

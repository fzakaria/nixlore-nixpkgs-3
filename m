From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-desktop-schemas: 3.2.18.7 -> 3.3.1
Date: Sat, 10 Nov 2018 07:27:44 +0000
Message-ID: <50137.c437564817@nixpkgs.nixlore.dev>
In-Reply-To: <50137@nixpkgs.nixlore.dev>
References: <50137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50137#issuecomment-437564817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50137&attempt_id=ab231051-b11d-46f1-a752-81f89004fb9e)

The following builds were skipped because they don't evaluate on x86_64-darwin: deepin.deepin-desktop-schemas

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debootstrap: 1.0.106 -> 1.0.107
Date: Fri, 17 Aug 2018 12:10:38 +0000
Message-ID: <45249.c413845817@nixpkgs.nixlore.dev>
In-Reply-To: <45249@nixpkgs.nixlore.dev>
References: <45249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45249#issuecomment-413845817
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45249&attempt_id=98f682cb-421e-4c73-acfe-adfd9af79eed)

The following builds were skipped because they don't evaluate on x86_64-darwin: debootstrap

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

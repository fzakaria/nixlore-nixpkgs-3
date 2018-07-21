From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appleseed: Fix non-executable items and Python bindings
Date: Sat, 21 Jul 2018 06:01:12 +0000
Message-ID: <43859.c406773340@nixpkgs.nixlore.dev>
In-Reply-To: <43859@nixpkgs.nixlore.dev>
References: <43859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43859#issuecomment-406773340
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43859&attempt_id=c2a0cbd2-0b38-46a1-9e1f-6780fcc39a95)

The following builds were skipped because they don't evaluate on x86_64-darwin: appleseed, python.pkgs.appleseed

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

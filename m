From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.janeStreet: 0.10 -> 0.11
Date: Thu, 05 Jul 2018 22:07:05 +0000
Message-ID: <43084.c402866857@nixpkgs.nixlore.dev>
In-Reply-To: <43084@nixpkgs.nixlore.dev>
References: <43084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43084#issuecomment-402866857
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43084&attempt_id=7309f2d5-db1f-469f-866f-13d1ea30e79d)

The following builds were skipped because they don't evaluate on x86_64-darwin: ocamlPackages.janeStreet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

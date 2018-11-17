From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clightning: 0.6.1 -> 0.6.2
Date: Sat, 17 Nov 2018 23:10:08 +0000
Message-ID: <50530.c439654406@nixpkgs.nixlore.dev>
In-Reply-To: <50530@nixpkgs.nixlore.dev>
References: <50530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50530#issuecomment-439654406
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50530&attempt_id=a7607ff1-896c-486a-a218-3089f12be418)

The following builds were skipped because they don't evaluate on x86_64-darwin: clightning

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

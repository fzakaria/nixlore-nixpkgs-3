From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libapparmor: drop patch, fix build w/musl
Date: Fri, 30 Nov 2018 01:46:38 +0000
Message-ID: <51261.c443060874@nixpkgs.nixlore.dev>
In-Reply-To: <51261@nixpkgs.nixlore.dev>
References: <51261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51261#issuecomment-443060874
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51261&attempt_id=2c9fb026-177c-4b07-8b9d-ac0501625ca2)

The following builds were skipped because they don't evaluate on x86_64-darwin: libapparmor

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

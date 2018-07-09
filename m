From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 5.2.8 -> 5.2.12 (18.03)
Date: Mon, 09 Jul 2018 20:15:36 +0000
Message-ID: <43237.c403605900@nixpkgs.nixlore.dev>
In-Reply-To: <43237@nixpkgs.nixlore.dev>
References: <43237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43237#issuecomment-403605900
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43237&attempt_id=0833d4d7-06d9-40f2-a40a-20228a179435)

The following builds were skipped because they don't evaluate on aarch64-linux: virtualbox, linuxPackages.virtualbox

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

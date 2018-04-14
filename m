From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lxd: 2.16 -> 3.0.0; fixes build
Date: Sat, 14 Apr 2018 10:13:23 +0000
Message-ID: <38929.c381318782@nixpkgs.nixlore.dev>
In-Reply-To: <38929@nixpkgs.nixlore.dev>
References: <38929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38929#issuecomment-381318782
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38929&attempt_id=64bbc6f1-51ac-401e-a550-30b46e5fbf61)

The following builds were skipped because they don't evaluate on x86_64-darwin: lxd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

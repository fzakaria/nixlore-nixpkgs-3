From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Dlang update
Date: Sun, 15 Apr 2018 09:42:20 +0000
Message-ID: <38958.c381393316@nixpkgs.nixlore.dev>
In-Reply-To: <38958@nixpkgs.nixlore.dev>
References: <38958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38958#issuecomment-381393316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38958&attempt_id=ec522eca-40c5-4edc-924a-9784890c7b8c)

The following builds were skipped because they don't evaluate on aarch64-linux: ldc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

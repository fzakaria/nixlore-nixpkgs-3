From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] debootstrap: 1.0.93 -> 1.0.95
Date: Sun, 01 Apr 2018 11:10:59 +0000
Message-ID: <38296.c377779477@nixpkgs.nixlore.dev>
In-Reply-To: <38296@nixpkgs.nixlore.dev>
References: <38296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38296#issuecomment-377779477
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38296&attempt_id=8cf02ce0-bbc6-4d01-bb86-f5f33707fc28)

The following builds were skipped because they don't evaluate on x86_64-darwin: debootstrap

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] facter: 3.10.0 -> 3.11.0
Date: Wed, 28 Mar 2018 14:59:09 +0000
Message-ID: <38003.c376918081@nixpkgs.nixlore.dev>
In-Reply-To: <38003@nixpkgs.nixlore.dev>
References: <38003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38003#issuecomment-376918081
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38003&attempt_id=10458329-d4ad-406f-b5f7-463f91d94f2a)

The following builds were skipped because they don't evaluate on x86_64-darwin: facter

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja: 1.20.0 -> 1.20.1
Date: Wed, 28 Mar 2018 16:46:49 +0000
Message-ID: <38008.c376955557@nixpkgs.nixlore.dev>
In-Reply-To: <38008@nixpkgs.nixlore.dev>
References: <38008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38008#issuecomment-376955557
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38008&attempt_id=df3f437a-087a-42fe-ab89-5e0a0d5b0443)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.caja

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

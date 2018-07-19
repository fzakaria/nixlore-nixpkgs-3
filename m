From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bfs: 1.2.2 -> 1.2.3
Date: Thu, 19 Jul 2018 01:02:21 +0000
Message-ID: <43793.c406120803@nixpkgs.nixlore.dev>
In-Reply-To: <43793@nixpkgs.nixlore.dev>
References: <43793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43793#issuecomment-406120803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43793&attempt_id=c8e4b36e-f685-42c9-908e-0b0ae1a30f15)

The following builds were skipped because they don't evaluate on x86_64-darwin: bfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avidemux: fix build with glibc 2.27
Date: Wed, 11 Apr 2018 23:48:27 +0000
Message-ID: <38815.c380630285@nixpkgs.nixlore.dev>
In-Reply-To: <38815@nixpkgs.nixlore.dev>
References: <38815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38815#issuecomment-380630285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38815&attempt_id=a4f9e204-a534-4dfa-b87a-15be3109c1a2)

The following builds were skipped because they don't evaluate on aarch64-linux: avidemux

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

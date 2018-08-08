From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geekbench: 4.1.1 -> 4.2.3
Date: Wed, 08 Aug 2018 11:09:49 +0000
Message-ID: <44709.c411370125@nixpkgs.nixlore.dev>
In-Reply-To: <44709@nixpkgs.nixlore.dev>
References: <44709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44709#issuecomment-411370125
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44709&attempt_id=1c0db74a-f570-46e5-a6e4-7d1bafaf6f5c)

The following builds were skipped because they don't evaluate on x86_64-linux: geekbench

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2c-tools: 3.1.2 -> 4.0
Date: Fri, 30 Mar 2018 02:58:35 +0000
Message-ID: <38093.c377432086@nixpkgs.nixlore.dev>
In-Reply-To: <38093@nixpkgs.nixlore.dev>
References: <38093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38093#issuecomment-377432086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38093&attempt_id=3bc6ee8d-703b-4861-a6ea-567a59159c15)

The following builds were skipped because they don't evaluate on x86_64-darwin: i2c-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.36 -> 2.37
Date: Sat, 31 Mar 2018 23:28:03 +0000
Message-ID: <38267.c377730752@nixpkgs.nixlore.dev>
In-Reply-To: <38267@nixpkgs.nixlore.dev>
References: <38267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38267#issuecomment-377730752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38267&attempt_id=78965fe0-ed25-4aee-8c94-1cf4591a749c)

The following builds were skipped because they don't evaluate on aarch64-linux: chromedriver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

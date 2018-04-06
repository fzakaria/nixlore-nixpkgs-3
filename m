From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sysbench: 1.0.13 -> 1.0.14
Date: Fri, 06 Apr 2018 04:04:35 +0000
Message-ID: <38500.c379142349@nixpkgs.nixlore.dev>
In-Reply-To: <38500@nixpkgs.nixlore.dev>
References: <38500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38500#issuecomment-379142349
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38500&attempt_id=483dab1f-7e9f-4814-a8b9-e0b913ce39c0)

The following builds were skipped because they don't evaluate on x86_64-darwin: sysbench

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

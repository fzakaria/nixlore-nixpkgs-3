From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenprint: 5.2.13 -> 5.2.14
Date: Fri, 13 Apr 2018 12:12:39 +0000
Message-ID: <38898.c381116390@nixpkgs.nixlore.dev>
In-Reply-To: <38898@nixpkgs.nixlore.dev>
References: <38898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38898#issuecomment-381116390
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38898&attempt_id=8e625d80-51f1-4e86-969d-09fd2b3cb270)

The following builds were skipped because they don't evaluate on x86_64-darwin: gutenprint

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccnet: 6.1.0 -> 6.1.7
Date: Sun, 08 Apr 2018 03:58:21 +0000
Message-ID: <38593.c379518236@nixpkgs.nixlore.dev>
In-Reply-To: <38593@nixpkgs.nixlore.dev>
References: <38593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38593#issuecomment-379518236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38593&attempt_id=bdbaf96d-1cfe-40b4-80ef-179a1078dda4)

The following builds were skipped because they don't evaluate on x86_64-darwin: ccnet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

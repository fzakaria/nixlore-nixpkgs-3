From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.spyder: 3.2.7 -> 3.2.8
Date: Fri, 30 Mar 2018 17:50:14 +0000
Message-ID: <38138.c377581419@nixpkgs.nixlore.dev>
In-Reply-To: <38138@nixpkgs.nixlore.dev>
References: <38138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38138#issuecomment-377581419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38138&attempt_id=7296fcaf-755e-4f5b-ae2d-0d96278bc973)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.spyder

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

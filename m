From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openfst: 1.6.6 -> 1.6.7
Date: Sat, 31 Mar 2018 07:48:17 +0000
Message-ID: <38190.c377674394@nixpkgs.nixlore.dev>
In-Reply-To: <38190@nixpkgs.nixlore.dev>
References: <38190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38190#issuecomment-377674394
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38190&attempt_id=28d08d81-50b2-46df-be11-ce6676b5117c)

The following builds were skipped because they don't evaluate on x86_64-darwin: openfst

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

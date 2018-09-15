From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Paket: 1.18.2 -> 5.179.1
Date: Sat, 15 Sep 2018 14:01:29 +0000
Message-ID: <46701.c421575100@nixpkgs.nixlore.dev>
In-Reply-To: <46701@nixpkgs.nixlore.dev>
References: <46701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46701#issuecomment-421575100
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46701&attempt_id=d093b806-1ce2-4e7c-a093-76dcd129b1d3)

The following builds were skipped because they don't evaluate on aarch64-linux: dotnetPackages.Paket

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

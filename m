From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27Packages.gipc: 0.5.0 -> 0.6.0
Date: Mon, 29 Oct 2018 11:08:26 +0000
Message-ID: <49005.c433871677@nixpkgs.nixlore.dev>
In-Reply-To: <49005@nixpkgs.nixlore.dev>
References: <49005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49005#issuecomment-433871677
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49005&attempt_id=6462adab-d04c-483b-9cbc-d539a937481f)

The following builds were skipped because they don't evaluate on x86_64-darwin: gdrivefs, python27Packages.gdrivefs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

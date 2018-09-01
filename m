From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plantuml: 1.2018.9 -> 1.2018.10
Date: Sat, 01 Sep 2018 21:18:59 +0000
Message-ID: <45802.c417887715@nixpkgs.nixlore.dev>
In-Reply-To: <45802@nixpkgs.nixlore.dev>
References: <45802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45802#issuecomment-417887715
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45802&attempt_id=1b242235-ed89-45a5-89b0-ca27e4384a6e)

The following builds were skipped because they don't evaluate on aarch64-linux: plantuml

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromedriver: 2.41 -> 2.42
Date: Tue, 25 Sep 2018 14:50:01 +0000
Message-ID: <47329.c424375248@nixpkgs.nixlore.dev>
In-Reply-To: <47329@nixpkgs.nixlore.dev>
References: <47329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47329#issuecomment-424375248
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47329&attempt_id=bd0292b6-1bea-4a87-9ed6-8f28c3071ed0)

The following builds were skipped because they don't evaluate on aarch64-linux: chromedriver

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

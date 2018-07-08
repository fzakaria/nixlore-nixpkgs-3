From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.mate-settings-daemon: 1.20.3 -> 1.21.0
Date: Sun, 08 Jul 2018 05:38:09 +0000
Message-ID: <43177.c403264006@nixpkgs.nixlore.dev>
In-Reply-To: <43177@nixpkgs.nixlore.dev>
References: <43177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43177#issuecomment-403264006
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43177&attempt_id=e7658163-58fb-4e34-aed1-aa30ba334e41)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.mate-settings-daemon

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

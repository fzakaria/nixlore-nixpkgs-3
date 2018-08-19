From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdwarf: 20180527 -> 20180809
Date: Sun, 19 Aug 2018 20:55:12 +0000
Message-ID: <45194.c414155180@nixpkgs.nixlore.dev>
In-Reply-To: <45194@nixpkgs.nixlore.dev>
References: <45194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45194#issuecomment-414155180
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45194&attempt_id=2a686506-2107-4755-a02b-8c60cc0c18b1)

The following builds were skipped because they don't evaluate on x86_64-darwin: dwarfdump, flatpak-builder

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

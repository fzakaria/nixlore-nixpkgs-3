From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland-protocols: 1.14 -> 1.15
Date: Sat, 07 Jul 2018 22:12:02 +0000
Message-ID: <43151.c403246087@nixpkgs.nixlore.dev>
In-Reply-To: <43151@nixpkgs.nixlore.dev>
References: <43151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43151#issuecomment-403246087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43151&attempt_id=ebfc1d94-b7bd-4114-a9ec-00d64ba25374)

The following builds were skipped because they don't evaluate on x86_64-darwin: wayland-protocols

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

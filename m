From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dex: grab simple upstream patch so it reports the right version
Date: Tue, 09 Oct 2018 00:59:26 +0000
Message-ID: <48088.c428025160@nixpkgs.nixlore.dev>
In-Reply-To: <48088@nixpkgs.nixlore.dev>
References: <48088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48088#issuecomment-428025160
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48088&attempt_id=d08802b4-4e53-419d-9e16-8324e5e04aa8)

The following builds were skipped because they don't evaluate on x86_64-darwin: dex

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

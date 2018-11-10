From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bdf2psf: 1.185 -> 1.187
Date: Sat, 10 Nov 2018 16:47:59 +0000
Message-ID: <50187.c437597543@nixpkgs.nixlore.dev>
In-Reply-To: <50187@nixpkgs.nixlore.dev>
References: <50187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50187#issuecomment-437597543
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50187&attempt_id=63b25f2c-14dd-4afa-9f68-a95f58e996a0)

The following builds were skipped because they don't evaluate on x86_64-darwin: gohufont

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

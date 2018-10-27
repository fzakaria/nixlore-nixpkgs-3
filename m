From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alsaTools: 1.1.6 -> 1.1.7
Date: Sat, 27 Oct 2018 11:22:44 +0000
Message-ID: <49236.c433612198@nixpkgs.nixlore.dev>
In-Reply-To: <49236@nixpkgs.nixlore.dev>
References: <49236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49236#issuecomment-433612198
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49236&attempt_id=894da334-2e7d-4e96-8f69-1b31b926b205)

The following builds were skipped because they don't evaluate on x86_64-darwin: alsaTools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

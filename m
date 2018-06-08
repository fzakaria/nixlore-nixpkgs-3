From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pynac: 0.7.19 -> 0.7.21
Date: Fri, 08 Jun 2018 08:27:46 +0000
Message-ID: <41662.c395688920@nixpkgs.nixlore.dev>
In-Reply-To: <41662@nixpkgs.nixlore.dev>
References: <41662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41662#issuecomment-395688920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41662&attempt_id=360c372c-bb41-4669-a46a-5edadc0566e4)

The following builds were skipped because they don't evaluate on x86_64-darwin: pynac

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

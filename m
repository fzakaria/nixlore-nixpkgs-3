From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openscenegraph: 3.4.0 -> 3.6.2
Date: Mon, 13 Aug 2018 06:08:23 +0000
Message-ID: <44942.c412416920@nixpkgs.nixlore.dev>
In-Reply-To: <44942@nixpkgs.nixlore.dev>
References: <44942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44942#issuecomment-412416920
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44942&attempt_id=5e77437a-4546-4e9c-924b-a56ecc7150b2)

The following builds were skipped because they don't evaluate on x86_64-darwin: openmw

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

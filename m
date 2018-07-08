From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja: 1.21.1 -> 1.21.2
Date: Sun, 08 Jul 2018 10:46:33 +0000
Message-ID: <43213.c403278951@nixpkgs.nixlore.dev>
In-Reply-To: <43213@nixpkgs.nixlore.dev>
References: <43213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43213#issuecomment-403278951
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43213&attempt_id=9b7b27bc-4bf1-42ed-b8a0-c2a094b32c0d)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.caja

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

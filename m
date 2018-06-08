From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: 3.2.1 -> 3.2.2
Date: Fri, 08 Jun 2018 15:43:17 +0000
Message-ID: <41705.c395801893@nixpkgs.nixlore.dev>
In-Reply-To: <41705@nixpkgs.nixlore.dev>
References: <41705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41705#issuecomment-395801893
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41705&attempt_id=728f90b2-fb26-4006-8756-f4f4445026ca)

The following builds were skipped because they don't evaluate on x86_64-darwin: guake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

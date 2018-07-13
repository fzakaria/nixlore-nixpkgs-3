From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomacs: 3.10.0 -> 3.10.2
Date: Fri, 13 Jul 2018 08:06:29 +0000
Message-ID: <43465.c404759344@nixpkgs.nixlore.dev>
In-Reply-To: <43465@nixpkgs.nixlore.dev>
References: <43465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43465#issuecomment-404759344
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43465&attempt_id=2a8fdbb4-c8ef-4f88-a38b-1eccee1193c9)

The following builds were skipped because they don't evaluate on x86_64-darwin: nomacs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

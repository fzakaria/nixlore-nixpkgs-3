From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] singularity: 2.5.2 -> 2.6.0
Date: Thu, 16 Aug 2018 20:00:31 +0000
Message-ID: <45142.c413667034@nixpkgs.nixlore.dev>
In-Reply-To: <45142@nixpkgs.nixlore.dev>
References: <45142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45142#issuecomment-413667034
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45142&attempt_id=74e502ea-3a7d-41eb-89c9-d5ca940e907f)

The following builds were skipped because they don't evaluate on x86_64-darwin: singularity

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

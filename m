From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipgrab: 3.6.9 -> 3.7.0
Date: Fri, 21 Sep 2018 00:07:58 +0000
Message-ID: <47082.c423373216@nixpkgs.nixlore.dev>
In-Reply-To: <47082@nixpkgs.nixlore.dev>
References: <47082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47082#issuecomment-423373216
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47082&attempt_id=37b0df01-1e7d-4e90-9af9-ce63881e7445)

The following builds were skipped because they don't evaluate on x86_64-darwin: clipgrab

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

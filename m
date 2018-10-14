From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] leatherman: 1.5.0 -> 1.5.2
Date: Sun, 14 Oct 2018 13:45:14 +0000
Message-ID: <48406.c429627704@nixpkgs.nixlore.dev>
In-Reply-To: <48406@nixpkgs.nixlore.dev>
References: <48406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48406#issuecomment-429627704
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48406&attempt_id=9242a8d3-e919-4d0f-ad5e-55af290b6c76)

The following builds were skipped because they don't evaluate on x86_64-darwin: leatherman

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

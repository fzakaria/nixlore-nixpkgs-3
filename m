From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clipster: 1.5.0 -> 2.0.0
Date: Wed, 11 Jul 2018 13:11:56 +0000
Message-ID: <43348.c404163578@nixpkgs.nixlore.dev>
In-Reply-To: <43348@nixpkgs.nixlore.dev>
References: <43348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43348#issuecomment-404163578
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43348&attempt_id=26728474-ad9d-431e-a040-c0d3b5812637)

The following builds were skipped because they don't evaluate on x86_64-darwin: clipster

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

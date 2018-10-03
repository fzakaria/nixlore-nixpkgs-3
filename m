From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscircle: 1.0.0 -> 1.1.0
Date: Wed, 03 Oct 2018 11:26:07 +0000
Message-ID: <47733.c426601723@nixpkgs.nixlore.dev>
In-Reply-To: <47733@nixpkgs.nixlore.dev>
References: <47733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47733#issuecomment-426601723
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47733&attempt_id=8f4b78c5-b6f0-430e-b8f7-6e9a4b8e12f0)

The following builds were skipped because they don't evaluate on x86_64-darwin: pscircle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

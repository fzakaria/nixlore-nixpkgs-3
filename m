From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] umockdev: 0.11.2 -> 0.11.3
Date: Wed, 02 May 2018 16:26:14 +0000
Message-ID: <39864.c386037773@nixpkgs.nixlore.dev>
In-Reply-To: <39864@nixpkgs.nixlore.dev>
References: <39864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39864#issuecomment-386037773
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39864&attempt_id=638e44ae-cea4-4f80-a5bc-14b51d2a5d03)

The following builds were skipped because they don't evaluate on x86_64-darwin: umockdev

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

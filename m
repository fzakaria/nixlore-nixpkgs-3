From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uriparser: 0.8.6 -> 0.9.0
Date: Sun, 28 Oct 2018 10:28:16 +0000
Message-ID: <49306.c433692827@nixpkgs.nixlore.dev>
In-Reply-To: <49306@nixpkgs.nixlore.dev>
References: <49306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49306#issuecomment-433692827
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49306&attempt_id=ef824f4f-3feb-459f-a0ad-5cb2c8e79c96)

The following builds were skipped because they don't evaluate on x86_64-darwin: uriparser

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

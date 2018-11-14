From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] refind: 0.11.3 -> 0.11.4
Date: Wed, 14 Nov 2018 00:37:42 +0000
Message-ID: <50336.c438493201@nixpkgs.nixlore.dev>
In-Reply-To: <50336@nixpkgs.nixlore.dev>
References: <50336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50336#issuecomment-438493201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50336&attempt_id=b4fd5d52-5609-4ca2-9700-70863ef84e14)

The following builds were skipped because they don't evaluate on aarch64-linux: refind

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gf2x: 1.1 -> 1.2
Date: Sun, 08 Jul 2018 21:37:14 +0000
Message-ID: <43230.c403319119@nixpkgs.nixlore.dev>
In-Reply-To: <43230@nixpkgs.nixlore.dev>
References: <43230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43230#issuecomment-403319119
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43230&attempt_id=aee03457-1607-49ac-8bd9-4a068a41ff0f)

The following builds were skipped because they don't evaluate on x86_64-darwin: gf2x

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

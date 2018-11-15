From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sudo: 1.8.25p1 -> 1.8.26
Date: Thu, 15 Nov 2018 19:25:23 +0000
Message-ID: <50422.c439160201@nixpkgs.nixlore.dev>
In-Reply-To: <50422@nixpkgs.nixlore.dev>
References: <50422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50422#issuecomment-439160201
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50422&attempt_id=ecb7ea73-2c42-44d7-a27e-39863fd9e5a2)

The following builds were skipped because they don't evaluate on x86_64-darwin: sudo

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

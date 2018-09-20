From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libisofs: 1.4.8 -> 1.5.0
Date: Thu, 20 Sep 2018 18:51:07 +0000
Message-ID: <47032.c423293285@nixpkgs.nixlore.dev>
In-Reply-To: <47032@nixpkgs.nixlore.dev>
References: <47032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47032#issuecomment-423293285
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47032&attempt_id=2cee2fbd-4e66-4a56-8271-0287837e9445)

The following builds were skipped because they don't evaluate on x86_64-darwin: libisofs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

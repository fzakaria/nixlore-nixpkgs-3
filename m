From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] guake: 3.2.2 -> 3.3.0
Date: Sun, 24 Jun 2018 07:39:50 +0000
Message-ID: <42501.c399736280@nixpkgs.nixlore.dev>
In-Reply-To: <42501@nixpkgs.nixlore.dev>
References: <42501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42501#issuecomment-399736280
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42501&attempt_id=0e25600a-631d-4e86-ad75-c4bdc69db491)

The following builds were skipped because they don't evaluate on x86_64-darwin: guake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

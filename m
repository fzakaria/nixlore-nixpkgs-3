From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rhdf5: fix installation
Date: Tue, 03 Jul 2018 12:57:34 +0000
Message-ID: <42879.c402147620@nixpkgs.nixlore.dev>
In-Reply-To: <42879@nixpkgs.nixlore.dev>
References: <42879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42879#issuecomment-402147620
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42879&attempt_id=49490872-409a-476a-b5d6-4a79d8eb6abb)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.rhdf5

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

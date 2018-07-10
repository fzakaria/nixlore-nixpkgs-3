From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.rhdf5: fix installation
Date: Tue, 10 Jul 2018 16:49:40 +0000
Message-ID: <43287.c403891444@nixpkgs.nixlore.dev>
In-Reply-To: <43287@nixpkgs.nixlore.dev>
References: <43287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43287#issuecomment-403891444
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43287&attempt_id=9e9926fc-a7b8-4c27-b777-aff157c8060a)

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

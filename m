From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.elpi: init at 1.0.5
Date: Thu, 20 Sep 2018 06:25:58 +0000
Message-ID: <46934.c423055341@nixpkgs.nixlore.dev>
In-Reply-To: <46934@nixpkgs.nixlore.dev>
References: <46934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46934#issuecomment-423055341
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46934&attempt_id=9b5007ef-5e91-4855-bd5d-d93ee1a22484)

The following builds were skipped because they don't evaluate on aarch64-linux: ocamlPackages.elpi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

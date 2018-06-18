From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osquery: 3.2.2 -> 3.2.8
Date: Mon, 18 Jun 2018 15:09:23 +0000
Message-ID: <42164.c398087706@nixpkgs.nixlore.dev>
In-Reply-To: <42164@nixpkgs.nixlore.dev>
References: <42164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42164#issuecomment-398087706
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42164&attempt_id=eced9d48-ff25-4b17-af76-f9fd68078b00)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.osquery

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

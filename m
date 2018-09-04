From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nullidentdmod: Init at 1.3
Date: Tue, 04 Sep 2018 16:50:56 +0000
Message-ID: <46040.c418440057@nixpkgs.nixlore.dev>
In-Reply-To: <46040@nixpkgs.nixlore.dev>
References: <46040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46040#issuecomment-418440057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46040&attempt_id=36c5fa1d-04a9-482c-91b8-ef59e5b17902)

The following builds were skipped because they don't evaluate on x86_64-darwin: nullidentdmod

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

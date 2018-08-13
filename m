From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsscsi: 0.29 -> 0.30
Date: Mon, 13 Aug 2018 22:52:09 +0000
Message-ID: <44742.c412692112@nixpkgs.nixlore.dev>
In-Reply-To: <44742@nixpkgs.nixlore.dev>
References: <44742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44742#issuecomment-412692112
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44742&attempt_id=cb7d1f1d-a575-4995-8ac2-8c3d5f21ca4d)

The following builds were skipped because they don't evaluate on x86_64-darwin: lsscsi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pscircle: init at v1.0.0
Date: Tue, 03 Jul 2018 13:25:49 +0000
Message-ID: <42870.c402156381@nixpkgs.nixlore.dev>
In-Reply-To: <42870@nixpkgs.nixlore.dev>
References: <42870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42870#issuecomment-402156381
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42870&attempt_id=753a73c4-64e4-468c-8c1e-21925a0a2b05)

The following builds were skipped because they don't evaluate on x86_64-darwin: pscircle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unetbootin: 657 -> 661
Date: Tue, 05 Jun 2018 23:20:50 +0000
Message-ID: <41514.c394891049@nixpkgs.nixlore.dev>
In-Reply-To: <41514@nixpkgs.nixlore.dev>
References: <41514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41514#issuecomment-394891049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41514&attempt_id=42538f5b-8153-4b24-9b96-3b078b8c3a03)

The following builds were skipped because they don't evaluate on aarch64-linux: unetbootin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

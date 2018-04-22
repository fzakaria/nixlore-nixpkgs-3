From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra: fix run-time dependencies after latest CPAN update.
Date: Sun, 22 Apr 2018 11:58:22 +0000
Message-ID: <39314.c383376298@nixpkgs.nixlore.dev>
In-Reply-To: <39314@nixpkgs.nixlore.dev>
References: <39314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39314#issuecomment-383376298
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39314&attempt_id=2615305d-7652-4f19-98d1-9511a97ddb79)

The following builds were skipped because they don't evaluate on aarch64-linux: hydra

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

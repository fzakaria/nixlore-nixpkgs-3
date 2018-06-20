From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages.RcppEigen: fix Darwin build
Date: Wed, 20 Jun 2018 17:44:58 +0000
Message-ID: <42289.c398837463@nixpkgs.nixlore.dev>
In-Reply-To: <42289@nixpkgs.nixlore.dev>
References: <42289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42289#issuecomment-398837463
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42289&attempt_id=e79f72bb-3772-4b0e-b8be-70408be681ad)

The following builds were skipped because they don't evaluate on aarch64-linux: rPackages.RcppEigen

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

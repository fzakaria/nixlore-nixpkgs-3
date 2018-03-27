From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Explicitly account for current limitations of RISC-V kernels
Date: Tue, 27 Mar 2018 12:28:43 +0000
Message-ID: <37803.c376506606@nixpkgs.nixlore.dev>
In-Reply-To: <37803@nixpkgs.nixlore.dev>
References: <37803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37803#issuecomment-376506606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37803&attempt_id=43817558-99fa-4d7d-b04e-252eb48e65db)

The following builds were skipped because they don't evaluate on x86_64-darwin: kexectools, libseccomp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180610 -> 20180716
Date: Sun, 22 Jul 2018 02:53:54 +0000
Message-ID: <43945.c406837286@nixpkgs.nixlore.dev>
In-Reply-To: <43945@nixpkgs.nixlore.dev>
References: <43945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43945#issuecomment-406837286
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43945&attempt_id=281949eb-5d2b-43a2-9cc4-2bffae5b17ff)

The following builds were skipped because they don't evaluate on aarch64-linux: closurecompiler

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

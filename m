From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clisp: Mark as broken for aarch64
Date: Sun, 14 Oct 2018 12:46:48 +0000
Message-ID: <48401.c429623648@nixpkgs.nixlore.dev>
In-Reply-To: <48401@nixpkgs.nixlore.dev>
References: <48401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48401#issuecomment-429623648
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48401&attempt_id=6afbf7b6-ecdb-4108-81f8-d9e17037fa34)

The following builds were skipped because they don't evaluate on aarch64-linux: clisp

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

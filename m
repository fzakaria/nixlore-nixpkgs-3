From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] elf-header: Init at <libc version>
Date: Sat, 15 Sep 2018 05:27:04 +0000
Message-ID: <46574.c421532516@nixpkgs.nixlore.dev>
In-Reply-To: <46574@nixpkgs.nixlore.dev>
References: <46574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46574#issuecomment-421532516
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46574&attempt_id=2b11883e-37f0-496d-ae25-82800e5151b8)

The following builds were skipped because they don't evaluate on x86_64-darwin: glibc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

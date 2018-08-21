From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javacard-devkit: allow overriding the java binary
Date: Tue, 21 Aug 2018 03:09:44 +0000
Message-ID: <45416.c414535544@nixpkgs.nixlore.dev>
In-Reply-To: <45416@nixpkgs.nixlore.dev>
References: <45416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45416#issuecomment-414535544
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45416&attempt_id=e070ebf3-8041-4335-b924-375037b48e7d)

The following builds were skipped because they don't evaluate on x86_64-linux: javacard-devkit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

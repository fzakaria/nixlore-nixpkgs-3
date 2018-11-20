From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180910 -> 20181008
Date: Tue, 20 Nov 2018 20:23:14 +0000
Message-ID: <50792.c440416976@nixpkgs.nixlore.dev>
In-Reply-To: <50792@nixpkgs.nixlore.dev>
References: <50792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50792#issuecomment-440416976
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50792&attempt_id=a4321e1c-26f9-47ea-878c-dfe0577649a2)

The following builds were skipped because they don't evaluate on aarch64-linux: emscripten

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

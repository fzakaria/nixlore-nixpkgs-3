From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] closurecompiler: 20180805 -> 20180910
Date: Wed, 31 Oct 2018 19:20:55 +0000
Message-ID: <48529.c434815087@nixpkgs.nixlore.dev>
In-Reply-To: <48529@nixpkgs.nixlore.dev>
References: <48529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48529#issuecomment-434815087
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48529&attempt_id=ad1fde36-21a1-4581-8dcf-49704843acf1)

The following builds were skipped because they don't evaluate on aarch64-linux: emscripten, faust2

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

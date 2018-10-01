From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-chrome: use default patchelf, "fixes" nacl_helper crashing.
Date: Mon, 01 Oct 2018 19:09:53 +0000
Message-ID: <47612.c426026894@nixpkgs.nixlore.dev>
In-Reply-To: <47612@nixpkgs.nixlore.dev>
References: <47612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47612#issuecomment-426026894
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47612&attempt_id=d2192a2c-dba6-4376-858f-a5fd9fc795d7)

The following builds were skipped because they don't evaluate on aarch64-linux: google-chrome

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

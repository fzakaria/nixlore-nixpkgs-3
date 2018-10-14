From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jbake: 2.6.1 -> 2.6.2
Date: Sun, 14 Oct 2018 15:33:01 +0000
Message-ID: <48420.c429636003@nixpkgs.nixlore.dev>
In-Reply-To: <48420@nixpkgs.nixlore.dev>
References: <48420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48420#issuecomment-429636003
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48420&attempt_id=9ed2c7ac-686d-468f-9c6d-aa9504fb6384)

The following builds were skipped because they don't evaluate on aarch64-linux: jbake

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

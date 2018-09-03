From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] 18.03/microcode
Date: Mon, 03 Sep 2018 22:40:08 +0000
Message-ID: <46018.c418201218@nixpkgs.nixlore.dev>
In-Reply-To: <46018@nixpkgs.nixlore.dev>
References: <46018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46018#issuecomment-418201218
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46018&attempt_id=8da414b1-d2b4-407f-8ad3-3fa5c156194d)

The following builds were skipped because they don't evaluate on aarch64-linux: microcodeIntel

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

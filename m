From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: 3.8 -> 3.8.1
Date: Mon, 02 Apr 2018 19:25:01 +0000
Message-ID: <38350.c378017846@nixpkgs.nixlore.dev>
In-Reply-To: <38350@nixpkgs.nixlore.dev>
References: <38350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38350#issuecomment-378017846
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38350&attempt_id=1984a810-ab07-4510-b858-0d7c93b5f3f7)

The following builds were skipped because they don't evaluate on aarch64-linux: criu

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

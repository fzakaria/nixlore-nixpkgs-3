From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Backport: godot: 2.1.4 -> 3.0 + godot_headers
Date: Tue, 27 Mar 2018 21:12:16 +0000
Message-ID: <37937.c376677057@nixpkgs.nixlore.dev>
In-Reply-To: <37937@nixpkgs.nixlore.dev>
References: <37937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37937#issuecomment-376677057
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37937&attempt_id=d8477c57-9e02-4eae-b603-de99a6acdcd9)

The following builds were skipped because they don't evaluate on aarch64-linux: godot

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

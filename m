From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] franz, maxx: switch to autoPatchelfHook
Date: Fri, 18 May 2018 16:20:02 +0000
Message-ID: <40703.c390258845@nixpkgs.nixlore.dev>
In-Reply-To: <40703@nixpkgs.nixlore.dev>
References: <40703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40703#issuecomment-390258845
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40703&attempt_id=f65e8dc9-0c54-4d58-b0ab-65006605484a)

The following builds were skipped because they don't evaluate on aarch64-linux: franz

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [18.03] openjdk10: 10.0.1 -> 10.0.2
Date: Fri, 31 Aug 2018 19:38:51 +0000
Message-ID: <45882.c417769457@nixpkgs.nixlore.dev>
In-Reply-To: <45882@nixpkgs.nixlore.dev>
References: <45882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45882#issuecomment-417769457
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45882&attempt_id=4a77e659-b69e-4a78-8ba8-aba084fcf638)

The following builds were skipped because they don't evaluate on aarch64-linux: openjdk10

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

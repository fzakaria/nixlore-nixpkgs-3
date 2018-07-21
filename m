From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bloop: 1.0.0-M11 -> 1.0.0
Date: Sat, 21 Jul 2018 14:23:02 +0000
Message-ID: <43879.c406799842@nixpkgs.nixlore.dev>
In-Reply-To: <43879@nixpkgs.nixlore.dev>
References: <43879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43879#issuecomment-406799842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43879&attempt_id=670d6688-7931-48cb-b618-c62ca272c4dc)

The following builds were skipped because they don't evaluate on aarch64-linux: bloop

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

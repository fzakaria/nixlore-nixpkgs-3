From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/munin: fix non-deterministic failure
Date: Sat, 25 Aug 2018 13:00:40 +0000
Message-ID: <45622.c415967701@nixpkgs.nixlore.dev>
In-Reply-To: <45622@nixpkgs.nixlore.dev>
References: <45622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45622#issuecomment-415967701
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45622&attempt_id=81fc91b3-d18f-45e6-9d64-5d81bfb69bb2)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.munin

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

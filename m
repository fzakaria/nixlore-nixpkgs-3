From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/mesos: fix test
Date: Wed, 29 Aug 2018 16:53:44 +0000
Message-ID: <45758.c417025577@nixpkgs.nixlore.dev>
In-Reply-To: <45758@nixpkgs.nixlore.dev>
References: <45758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45758#issuecomment-417025577
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45758&attempt_id=d3b2eed0-d990-4f6f-84af-f300712d6960)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.mesos

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/kafka: fix and refactor tests
Date: Sat, 12 May 2018 00:43:43 +0000
Message-ID: <40390.c388517803@nixpkgs.nixlore.dev>
In-Reply-To: <40390@nixpkgs.nixlore.dev>
References: <40390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40390#issuecomment-388517803
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40390&attempt_id=43b96449-a5de-40c6-bf86-b4d31f50daf4)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.kafka.kafka_1_0

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

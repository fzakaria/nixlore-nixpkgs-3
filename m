From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flink: 1.4.2 -> 1.5.0
Date: Wed, 11 Jul 2018 19:41:43 +0000
Message-ID: <43377.c404287214@nixpkgs.nixlore.dev>
In-Reply-To: <43377@nixpkgs.nixlore.dev>
References: <43377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43377#issuecomment-404287214
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43377&attempt_id=e1e5e834-07e7-498a-9913-e41bca205e09)

The following builds were skipped because they don't evaluate on aarch64-linux: flink, flink_1_3

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

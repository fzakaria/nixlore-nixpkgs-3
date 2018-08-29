From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hhvm: mark as broken
Date: Wed, 29 Aug 2018 14:57:59 +0000
Message-ID: <45745.c416985086@nixpkgs.nixlore.dev>
In-Reply-To: <45745@nixpkgs.nixlore.dev>
References: <45745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45745#issuecomment-416985086
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45745&attempt_id=407c066f-cfde-4290-ae81-a32591112a96)

The following builds were skipped because they don't evaluate on aarch64-linux: hhvm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

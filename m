From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] slack: 3.1.0 -> 3.2.0-beta2
Date: Thu, 24 May 2018 20:41:29 +0000
Message-ID: <41051.c391852475@nixpkgs.nixlore.dev>
In-Reply-To: <41051@nixpkgs.nixlore.dev>
References: <41051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41051#issuecomment-391852475
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41051&attempt_id=5f4fdd35-1bd6-433c-aa79-381c1f521d0b)

The following builds were skipped because they don't evaluate on aarch64-linux: slack

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

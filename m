From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] simp_le: 0.8.0 -> 0.9.0
Date: Sat, 04 Aug 2018 21:13:15 +0000
Message-ID: <44469.c410477974@nixpkgs.nixlore.dev>
In-Reply-To: <44469@nixpkgs.nixlore.dev>
References: <44469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44469#issuecomment-410477974
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44469&attempt_id=92a2d22c-7d22-4385-9910-d54f8fa4eaae)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.acme

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ibus-engines.table: 1.9.18 -> 1.9.20
Date: Mon, 07 May 2018 10:22:21 +0000
Message-ID: <40100.c387023325@nixpkgs.nixlore.dev>
In-Reply-To: <40100@nixpkgs.nixlore.dev>
References: <40100@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40100#issuecomment-387023325
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40100&attempt_id=0e8835bd-609a-4ef2-8bcb-c465a36c51d4)

The following builds were skipped because they don't evaluate on x86_64-darwin: ibus-engines.table

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

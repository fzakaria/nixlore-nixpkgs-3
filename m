From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mate.caja: 1.21.0 -> 1.21.1
Date: Mon, 14 May 2018 12:36:16 +0000
Message-ID: <40497.c388801290@nixpkgs.nixlore.dev>
In-Reply-To: <40497@nixpkgs.nixlore.dev>
References: <40497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40497#issuecomment-388801290
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40497&attempt_id=0cc45355-af81-4b25-9d37-8eddb14e2f80)

The following builds were skipped because they don't evaluate on x86_64-darwin: mate.caja

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

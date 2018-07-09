From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] botan: 2.6.0 -> 2.7.0
Date: Mon, 09 Jul 2018 05:34:56 +0000
Message-ID: <43223.c403364711@nixpkgs.nixlore.dev>
In-Reply-To: <43223@nixpkgs.nixlore.dev>
References: <43223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43223#issuecomment-403364711
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43223&attempt_id=14b07d4c-2999-4be8-9304-4dcc01c0f955)

The following builds were skipped because they don't evaluate on aarch64-linux: tests.powerdns

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

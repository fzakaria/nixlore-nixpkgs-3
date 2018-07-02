From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Idris: Wrap with IDRIS_CC
Date: Mon, 02 Jul 2018 02:35:39 +0000
Message-ID: <42855.c401655859@nixpkgs.nixlore.dev>
In-Reply-To: <42855@nixpkgs.nixlore.dev>
References: <42855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42855#issuecomment-401655859
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42855&attempt_id=77ce6464-9cd6-4b28-a718-7bfd60b6ab6c)

The following builds were skipped because they don't evaluate on aarch64-linux: idris

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

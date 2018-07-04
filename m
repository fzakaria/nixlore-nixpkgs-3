From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pciutils: 3.5.6 -> 3.6.0
Date: Wed, 04 Jul 2018 03:16:05 +0000
Message-ID: <42969.c402351195@nixpkgs.nixlore.dev>
In-Reply-To: <42969@nixpkgs.nixlore.dev>
References: <42969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42969#issuecomment-402351195
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42969&attempt_id=87321e1a-79a4-4c66-8935-d22aad140091)

The following builds were skipped because they don't evaluate on x86_64-darwin: pciutils

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

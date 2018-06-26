From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] configuration-hackage2nix: language-puppet
Date: Tue, 26 Jun 2018 16:11:41 +0000
Message-ID: <42612.c400370666@nixpkgs.nixlore.dev>
In-Reply-To: <42612@nixpkgs.nixlore.dev>
References: <42612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42612#issuecomment-400370666
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42612&attempt_id=52664861-7e24-444f-8c1f-05eefc5c79ee)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.language-puppet

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

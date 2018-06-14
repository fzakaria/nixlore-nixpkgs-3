From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] innoextract: 1.6 -> 1.7
Date: Thu, 14 Jun 2018 12:56:46 +0000
Message-ID: <42008.c397285559@nixpkgs.nixlore.dev>
In-Reply-To: <42008@nixpkgs.nixlore.dev>
References: <42008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42008#issuecomment-397285559
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42008&attempt_id=f6149c70-1a38-4c82-8d19-837a31d531b2)

The following builds were skipped because they don't evaluate on x86_64-darwin: innoextract

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

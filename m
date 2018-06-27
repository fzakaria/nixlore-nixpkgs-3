From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nexus: 3.11.0 -> 3.12.1
Date: Wed, 27 Jun 2018 06:56:45 +0000
Message-ID: <42636.c400563626@nixpkgs.nixlore.dev>
In-Reply-To: <42636@nixpkgs.nixlore.dev>
References: <42636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42636#issuecomment-400563626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42636&attempt_id=6eac5773-8713-483d-9200-084d1f1b1426)

The following builds were skipped because they don't evaluate on aarch64-linux: nexus

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

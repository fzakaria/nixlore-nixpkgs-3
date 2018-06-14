From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Tilix 1.8.1, gtkd 3.8.3
Date: Thu, 14 Jun 2018 21:21:05 +0000
Message-ID: <42047.c397442164@nixpkgs.nixlore.dev>
In-Reply-To: <42047@nixpkgs.nixlore.dev>
References: <42047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42047#issuecomment-397442164
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42047&attempt_id=8c6020ca-e290-40ca-965b-e29e8ea56217)

The following builds were skipped because they don't evaluate on aarch64-linux: gtkd, tilix

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

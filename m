From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pony-stable: 0.1.3 -> 0.1.4
Date: Sat, 23 Jun 2018 20:29:01 +0000
Message-ID: <42459.c399708545@nixpkgs.nixlore.dev>
In-Reply-To: <42459@nixpkgs.nixlore.dev>
References: <42459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42459#issuecomment-399708545
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42459&attempt_id=ddae536a-3a2e-499d-9098-6d0a72a26ed7)

The following builds were skipped because they don't evaluate on aarch64-linux: pony-stable

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

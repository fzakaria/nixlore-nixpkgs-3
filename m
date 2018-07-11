From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.trash: f68ad25a -> 0.9.1
Date: Wed, 11 Jul 2018 16:39:15 +0000
Message-ID: <43361.c404234712@nixpkgs.nixlore.dev>
In-Reply-To: <43361@nixpkgs.nixlore.dev>
References: <43361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43361#issuecomment-404234712
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43361&attempt_id=b9b0567d-0e1d-47a5-ad8f-18a2f81968a5)

The following builds were skipped because they don't evaluate on aarch64-linux: darwin.trash

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sigrok-cli: 0.7.0 -> 0.7.1
Date: Thu, 08 Nov 2018 22:18:05 +0000
Message-ID: <49949.c437176419@nixpkgs.nixlore.dev>
In-Reply-To: <49949@nixpkgs.nixlore.dev>
References: <49949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49949#issuecomment-437176419
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49949&attempt_id=37d5eb11-440d-4443-94c6-f0f71898fd9d)

The following builds were skipped because they don't evaluate on x86_64-darwin: sigrok-cli

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

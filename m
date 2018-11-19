From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] open-vm-tools: 10.3.0 -> 10.3.5
Date: Mon, 19 Nov 2018 04:46:38 +0000
Message-ID: <50670.c439770539@nixpkgs.nixlore.dev>
In-Reply-To: <50670@nixpkgs.nixlore.dev>
References: <50670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50670#issuecomment-439770539
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50670&attempt_id=4684d343-5d0f-4d55-b6d8-ef046049494e)

The following builds were skipped because they don't evaluate on x86_64-darwin: open-vm-tools

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

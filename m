From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.1.12 -> 3.2.0
Date: Mon, 21 May 2018 04:39:22 +0000
Message-ID: <40870.c390551324@nixpkgs.nixlore.dev>
In-Reply-To: <40870@nixpkgs.nixlore.dev>
References: <40870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40870#issuecomment-390551324
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40870&attempt_id=75429e8c-a8a1-4103-941b-01a2102caf40)

The following builds were skipped because they don't evaluate on x86_64-darwin: calamares

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

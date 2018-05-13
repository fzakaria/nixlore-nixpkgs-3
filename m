From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: add missing virt-install runtime dependencies
Date: Sun, 13 May 2018 17:56:12 +0000
Message-ID: <40380.c388644460@nixpkgs.nixlore.dev>
In-Reply-To: <40380@nixpkgs.nixlore.dev>
References: <40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40380#issuecomment-388644460
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40380&attempt_id=598913de-95a2-4ccc-80e5-956ad67510b9)

The following builds were skipped because they don't evaluate on x86_64-darwin: virtmanager

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virtmanager: add missing virt-install runtime dependencies
Date: Fri, 11 May 2018 20:59:22 +0000
Message-ID: <40380.c388484098@nixpkgs.nixlore.dev>
In-Reply-To: <40380@nixpkgs.nixlore.dev>
References: <40380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40380#issuecomment-388484098
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40380&attempt_id=abc6cfbf-6155-4c98-bd53-bd72c3abf6f4)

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

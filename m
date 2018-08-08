From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nwjs: 0.23.6 -> 0.32.0
Date: Wed, 08 Aug 2018 18:01:53 +0000
Message-ID: <44738.c411497829@nixpkgs.nixlore.dev>
In-Reply-To: <44738@nixpkgs.nixlore.dev>
References: <44738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44738#issuecomment-411497829
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44738&attempt_id=2dead7cb-4a90-4e4e-82cb-2550ed3d105d)

The following builds were skipped because they don't evaluate on aarch64-linux: nwjs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

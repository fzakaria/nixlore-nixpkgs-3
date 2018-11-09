From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencollada: 1.6.65 -> 1.6.66
Date: Fri, 09 Nov 2018 15:20:59 +0000
Message-ID: <50027.c437391708@nixpkgs.nixlore.dev>
In-Reply-To: <50027@nixpkgs.nixlore.dev>
References: <50027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50027#issuecomment-437391708
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50027&attempt_id=7bbd03a8-1660-42f5-830b-cc4c5a976554)

The following builds were skipped because they don't evaluate on aarch64-linux: blender

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

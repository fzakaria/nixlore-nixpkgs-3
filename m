From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Crystal: 0.24.2 -> 0.25.0
Date: Mon, 11 Jun 2018 12:23:17 +0000
Message-ID: <41834.c396224988@nixpkgs.nixlore.dev>
In-Reply-To: <41834@nixpkgs.nixlore.dev>
References: <41834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41834#issuecomment-396224988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41834&attempt_id=d87aabd7-bc24-4725-9bce-1b38383ee6b1)

The following builds were skipped because they don't evaluate on aarch64-linux: mint

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

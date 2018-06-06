From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Mint: 2018-05-27 -> 0.0.3
Date: Wed, 06 Jun 2018 19:59:48 +0000
Message-ID: <41554.c395194626@nixpkgs.nixlore.dev>
In-Reply-To: <41554@nixpkgs.nixlore.dev>
References: <41554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41554#issuecomment-395194626
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41554&attempt_id=a6b14003-f044-4ee7-93c8-248ccd06fcd4)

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

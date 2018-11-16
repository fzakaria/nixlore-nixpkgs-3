From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] retdec: bump yaramod dep to fix 2/bison 3.2+
Date: Fri, 16 Nov 2018 14:55:37 +0000
Message-ID: <50458.c439417994@nixpkgs.nixlore.dev>
In-Reply-To: <50458@nixpkgs.nixlore.dev>
References: <50458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50458#issuecomment-439417994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50458&attempt_id=d04a5b08-19c1-4d9a-87d9-ef04e86c68f2)

The following builds were skipped because they don't evaluate on aarch64-linux: retdec

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

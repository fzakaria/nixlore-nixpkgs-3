From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bookworm: 2018-10-21 -> unstable-2018-11-19
Date: Mon, 19 Nov 2018 16:27:31 +0000
Message-ID: <50742.c439954151@nixpkgs.nixlore.dev>
In-Reply-To: <50742@nixpkgs.nixlore.dev>
References: <50742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50742#issuecomment-439954151
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50742&attempt_id=f6904654-c3f4-4d4a-9d33-18f1214ef846)

The following builds were skipped because they don't evaluate on aarch64-linux: bookworm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.5.0.2 -> 1.5.1
Date: Wed, 21 Nov 2018 19:19:00 +0000
Message-ID: <50754.c440780850@nixpkgs.nixlore.dev>
In-Reply-To: <50754@nixpkgs.nixlore.dev>
References: <50754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50754#issuecomment-440780850
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50754&attempt_id=fd9d9019-0c66-49e4-a2fb-5a06cdecc4fd)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages.evdi

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

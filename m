From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] linuxPackages.evdi: 1.5.0 -> 1.5.0.2
Date: Fri, 12 Oct 2018 21:17:07 +0000
Message-ID: <46280.c429464890@nixpkgs.nixlore.dev>
In-Reply-To: <46280@nixpkgs.nixlore.dev>
References: <46280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46280#issuecomment-429464890
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46280&attempt_id=4214c92e-c17b-4d73-b3c6-d5eece0e5854)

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

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tirpc, zfs: fixups, support using tirpc w/zfs
Date: Sun, 25 Mar 2018 23:23:52 +0000
Message-ID: <37809.c376012313@nixpkgs.nixlore.dev>
In-Reply-To: <37809@nixpkgs.nixlore.dev>
References: <37809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37809#issuecomment-376012313
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37809&attempt_id=2534a4a3-a28f-44da-a46d-ba947d2c3021)

The following builds were skipped because they don't evaluate on x86_64-darwin: zfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

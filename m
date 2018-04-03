From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: fix non-deterministic build failure
Date: Tue, 03 Apr 2018 15:22:41 +0000
Message-ID: <38392.c378289148@nixpkgs.nixlore.dev>
In-Reply-To: <38392@nixpkgs.nixlore.dev>
References: <38392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38392#issuecomment-378289148
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38392&attempt_id=7e1aa058-e9a4-4162-866d-c0a1a7c2ddb6)

The following builds were skipped because they don't evaluate on x86_64-darwin: gvfs, gnome3.gvfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

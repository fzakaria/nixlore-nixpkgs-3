From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] btrfs-progs: disable backtrace, fix build w/musl
Date: Mon, 26 Mar 2018 00:08:57 +0000
Message-ID: <37818.c376015012@nixpkgs.nixlore.dev>
In-Reply-To: <37818@nixpkgs.nixlore.dev>
References: <37818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37818#issuecomment-376015012
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37818&attempt_id=dd3e7559-df74-43bd-b667-e054dc7faa21)

The following builds were skipped because they don't evaluate on x86_64-darwin: btrfs-progs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

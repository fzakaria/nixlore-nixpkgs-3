From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parted: add missing fnctl include, fix w/musl
Date: Tue, 27 Mar 2018 20:18:20 +0000
Message-ID: <37933.c376660798@nixpkgs.nixlore.dev>
In-Reply-To: <37933@nixpkgs.nixlore.dev>
References: <37933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37933#issuecomment-376660798
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37933&attempt_id=56d34d3a-e802-4a6c-91fc-5e00af9b7be3)

The following builds were skipped because they don't evaluate on x86_64-darwin: parted

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

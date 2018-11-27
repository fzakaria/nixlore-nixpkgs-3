From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-editors: 2018.2 -> 2018.3
Date: Tue, 27 Nov 2018 14:08:23 +0000
Message-ID: <51108.c442070605@nixpkgs.nixlore.dev>
In-Reply-To: <51108@nixpkgs.nixlore.dev>
References: <51108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51108#issuecomment-442070605
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51108&attempt_id=ff4fb966-ab68-46d5-a05b-c21846ab94af)

The following builds were skipped because they don't evaluate on aarch64-linux: jetbrains.pycharm-community

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

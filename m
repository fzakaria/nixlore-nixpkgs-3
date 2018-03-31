From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Major update of various JetBrains IDEs
Date: Sat, 31 Mar 2018 23:15:47 +0000
Message-ID: <38229.c377730204@nixpkgs.nixlore.dev>
In-Reply-To: <38229@nixpkgs.nixlore.dev>
References: <38229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38229#issuecomment-377730204
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38229&attempt_id=d27e797f-b812-469a-b2a3-8c1b95acf677)

The following builds were skipped because they don't evaluate on aarch64-linux: jetbrains.clion, jetbrains.goland, jetbrains.idea-community, jetbrains.idea-ultimate, jetbrains.phpstorm, jetbrains.pycharm-community, jetbrains.pycharm-professional, jetbrains.webstorm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

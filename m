From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyodbc: fix build
Date: Sat, 15 Sep 2018 15:48:26 +0000
Message-ID: <46703.c421589705@nixpkgs.nixlore.dev>
In-Reply-To: <46703@nixpkgs.nixlore.dev>
References: <46703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46703#issuecomment-421589705
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46703&attempt_id=920ddba1-ada0-4ea6-acb5-7fa2867f3f97)

The following builds were skipped because they don't evaluate on x86_64-darwin: python27Packages.pyodbc, python36Packages.pyodbc

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

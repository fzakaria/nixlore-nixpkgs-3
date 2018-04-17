From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] partclone: add support for various filesystems
Date: Tue, 17 Apr 2018 19:20:22 +0000
Message-ID: <39080.c382110752@nixpkgs.nixlore.dev>
In-Reply-To: <39080@nixpkgs.nixlore.dev>
References: <39080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39080#issuecomment-382110752
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39080&attempt_id=5767c1da-7ab1-485e-b2e3-124820073719)

The following builds were skipped because they don't evaluate on x86_64-darwin: partclone

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

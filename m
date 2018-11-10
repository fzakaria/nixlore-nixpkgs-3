From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] checkstyle: 8.13 -> 8.14
Date: Sat, 10 Nov 2018 06:53:30 +0000
Message-ID: <50133.c437563353@nixpkgs.nixlore.dev>
In-Reply-To: <50133@nixpkgs.nixlore.dev>
References: <50133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50133#issuecomment-437563353
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50133&attempt_id=2f2c198c-51c1-4d46-a896-8eeae8e524bf)

The following builds were skipped because they don't evaluate on aarch64-linux: checkstyle

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

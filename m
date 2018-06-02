From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] androidndk: Fixes missing libraries for prebuilt clang
Date: Sat, 02 Jun 2018 00:54:44 +0000
Message-ID: <41020.c394044197@nixpkgs.nixlore.dev>
In-Reply-To: <41020@nixpkgs.nixlore.dev>
References: <41020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41020#issuecomment-394044197
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41020&attempt_id=da9d7cad-7162-4d90-8927-7f209f75ddfd)

The following builds were skipped because they don't evaluate on aarch64-linux: androidenv.androidndk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

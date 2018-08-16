From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitkraken: 3.6.6 -> 4.0.1
Date: Thu, 16 Aug 2018 07:31:08 +0000
Message-ID: <45085.c413453049@nixpkgs.nixlore.dev>
In-Reply-To: <45085@nixpkgs.nixlore.dev>
References: <45085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45085#issuecomment-413453049
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45085&attempt_id=2ac80d64-f450-4455-ad42-7d5bf2671bc5)

The following builds were skipped because they don't evaluate on aarch64-linux: gitkraken

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

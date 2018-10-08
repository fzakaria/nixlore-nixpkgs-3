From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] soulseekqt : refactoring appimage manipulation to be more generic.
Date: Mon, 08 Oct 2018 18:54:18 +0000
Message-ID: <44511.c427942606@nixpkgs.nixlore.dev>
In-Reply-To: <44511@nixpkgs.nixlore.dev>
References: <44511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44511#issuecomment-427942606
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44511&attempt_id=695e752a-cbea-4bba-bdcb-b854cd66042b)

The following builds were skipped because they don't evaluate on aarch64-linux: soulseekqt

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

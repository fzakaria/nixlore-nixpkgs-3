From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpsprune: 19 -> 19.1
Date: Fri, 31 Aug 2018 00:47:59 +0000
Message-ID: <45831.c417513884@nixpkgs.nixlore.dev>
In-Reply-To: <45831@nixpkgs.nixlore.dev>
References: <45831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45831#issuecomment-417513884
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45831&attempt_id=e24f3935-eae7-4fe7-a11d-59e8d46145e4)

The following builds were skipped because they don't evaluate on aarch64-linux: gpsprune

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

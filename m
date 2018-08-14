From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vscode from 1.15.1 -> 1.26.0
Date: Tue, 14 Aug 2018 17:39:53 +0000
Message-ID: <45029.c412955614@nixpkgs.nixlore.dev>
In-Reply-To: <45029@nixpkgs.nixlore.dev>
References: <45029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45029#issuecomment-412955614
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45029&attempt_id=0c35a065-20bc-42e4-b084-f0855cb8e119)

The following builds were skipped because they don't evaluate on x86_64-linux: vscode

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

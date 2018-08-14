From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update vscode from 1.15.1 -> 1.26.0
Date: Tue, 14 Aug 2018 17:40:10 +0000
Message-ID: <45029.c412955713@nixpkgs.nixlore.dev>
In-Reply-To: <45029@nixpkgs.nixlore.dev>
References: <45029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45029#issuecomment-412955713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45029&attempt_id=4aec292b-7a33-4aa7-a2f2-504a9932fa0c)

The following builds were skipped because they don't evaluate on aarch64-linux: vscode

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

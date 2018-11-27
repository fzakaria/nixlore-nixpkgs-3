From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains-editors: 2018.2 -> 2018.3
Date: Tue, 27 Nov 2018 14:02:52 +0000
Message-ID: <51108.c442068813@nixpkgs.nixlore.dev>
In-Reply-To: <51108@nixpkgs.nixlore.dev>
References: <51108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51108#issuecomment-442068813
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51108&attempt_id=8c0c5109-8d4d-4e12-bc1f-3c4918f53344)

The following builds were skipped because they don't evaluate on aarch64-linux: jetbrains.idea-community

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

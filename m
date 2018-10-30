From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-cloud-sdk: 215.0.0 -> 222.0.0
Date: Tue, 30 Oct 2018 10:11:26 +0000
Message-ID: <49444.c434242763@nixpkgs.nixlore.dev>
In-Reply-To: <49444@nixpkgs.nixlore.dev>
References: <49444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49444#issuecomment-434242763
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49444&attempt_id=ea74df3d-6dae-47a6-ba97-fc4e166aaa68)

The following builds were skipped because they don't evaluate on aarch64-linux: google-cloud-sdk

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

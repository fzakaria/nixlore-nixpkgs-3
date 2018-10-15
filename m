From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fwupd: Fix daemon config not being found
Date: Mon, 15 Oct 2018 07:06:02 +0000
Message-ID: <48427.c429731387@nixpkgs.nixlore.dev>
In-Reply-To: <48427@nixpkgs.nixlore.dev>
References: <48427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48427#issuecomment-429731387
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48427&attempt_id=596a69d7-53ea-4dfc-acb8-69c3c9bfce28)

The following builds were skipped because they don't evaluate on aarch64-linux: fwupd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

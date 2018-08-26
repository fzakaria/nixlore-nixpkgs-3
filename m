From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build, 12.2.2 -> 12.2.7
Date: Sun, 26 Aug 2018 11:39:35 +0000
Message-ID: <45645.c416032534@nixpkgs.nixlore.dev>
In-Reply-To: <45645@nixpkgs.nixlore.dev>
References: <45645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45645#issuecomment-416032534
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45645&attempt_id=3ca796be-1be2-4f6c-b83d-84da72f25cd0)

The following builds were skipped because they don't evaluate on aarch64-linux: ceph

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

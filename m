From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ceph: fix build, 12.2.2 -> 12.2.7
Date: Sun, 26 Aug 2018 11:39:49 +0000
Message-ID: <45645.c416032551@nixpkgs.nixlore.dev>
In-Reply-To: <45645@nixpkgs.nixlore.dev>
References: <45645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45645#issuecomment-416032551
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45645&attempt_id=357f8f9e-df19-44c3-ad1f-32f3cf8d4439)

The following builds were skipped because they don't evaluate on x86_64-darwin: ceph

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

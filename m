From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libguestfs: 1.38.2 -> 1.38.3
Date: Sat, 21 Jul 2018 09:02:21 +0000
Message-ID: <43752.c406782317@nixpkgs.nixlore.dev>
In-Reply-To: <43752@nixpkgs.nixlore.dev>
References: <43752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43752#issuecomment-406782317
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43752&attempt_id=f6a59522-0611-47f3-b169-27c765638ee2)

The following builds were skipped because they don't evaluate on aarch64-linux: libguestfs

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] softhsm: 2.4.0 -> 2.5.0
Date: Wed, 03 Oct 2018 09:26:41 +0000
Message-ID: <47727.c426569856@nixpkgs.nixlore.dev>
In-Reply-To: <47727@nixpkgs.nixlore.dev>
References: <47727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47727#issuecomment-426569856
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47727&attempt_id=5c2aa8a8-1de4-4b3d-84c2-a68b05f1a627)

The following builds were skipped because they don't evaluate on aarch64-linux: softhsm

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

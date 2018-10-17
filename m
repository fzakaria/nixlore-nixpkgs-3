From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] unifiStable: 5.8.30 -> 5.9.29
Date: Wed, 17 Oct 2018 07:37:27 +0000
Message-ID: <48608.c430522719@nixpkgs.nixlore.dev>
In-Reply-To: <48608@nixpkgs.nixlore.dev>
References: <48608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48608#issuecomment-430522719
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48608&attempt_id=1ed77fab-cbf8-4235-9e99-0365807e0d27)

The following builds were skipped because they don't evaluate on aarch64-linux: unifiStable

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] why3: 1.0.0 -> 1.1.0
Date: Thu, 18 Oct 2018 06:15:15 +0000
Message-ID: <48653.c430887821@nixpkgs.nixlore.dev>
In-Reply-To: <48653@nixpkgs.nixlore.dev>
References: <48653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48653#issuecomment-430887821
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48653&attempt_id=d1f59e91-28ea-4716-821a-9da6005c6b99)

The following builds were skipped because they don't evaluate on aarch64-linux: framac

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

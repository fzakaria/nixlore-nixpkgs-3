From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flent: fix fetchFromGitHub version
Date: Wed, 06 Jun 2018 02:37:09 +0000
Message-ID: <41520.c394921331@nixpkgs.nixlore.dev>
In-Reply-To: <41520@nixpkgs.nixlore.dev>
References: <41520@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41520#issuecomment-394921331
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41520&attempt_id=9a908bd7-96bf-4a92-b551-90b218562c1c)

The following builds were skipped because they don't evaluate on aarch64-linux: flent

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

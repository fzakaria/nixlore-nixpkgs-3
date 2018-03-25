From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.shell-conduit: fix build
Date: Sun, 25 Mar 2018 15:01:49 +0000
Message-ID: <37766.c375976981@nixpkgs.nixlore.dev>
In-Reply-To: <37766@nixpkgs.nixlore.dev>
References: <37766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37766#issuecomment-375976981
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37766&attempt_id=2a97fe57-1614-4594-baa8-71de057cd22c)

The following builds were skipped because they don't evaluate on aarch64-linux: haskellPackages.shell-conduit

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.sysdig: 0.22.1 -> 0.23.1
Date: Thu, 06 Sep 2018 18:18:53 +0000
Message-ID: <46177.c419192802@nixpkgs.nixlore.dev>
In-Reply-To: <46177@nixpkgs.nixlore.dev>
References: <46177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46177#issuecomment-419192802
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46177&attempt_id=afef8e72-65f9-4df7-bc9d-d5eb8cf470f3)

The following builds were skipped because they don't evaluate on aarch64-linux: linuxPackages.sysdig

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

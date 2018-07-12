From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zoom-us: fix runtime qt environment
Date: Thu, 12 Jul 2018 19:30:46 +0000
Message-ID: <43426.c404625011@nixpkgs.nixlore.dev>
In-Reply-To: <43426@nixpkgs.nixlore.dev>
References: <43426@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43426#issuecomment-404625011
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43426&attempt_id=193148af-517f-49b6-a984-4f4ba9ea62b4)

The following builds were skipped because they don't evaluate on aarch64-linux: zoom-us

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

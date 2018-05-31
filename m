From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.amazon_kclpy: init at 1.5.0
Date: Thu, 31 May 2018 12:05:55 +0000
Message-ID: <41310.c393508895@nixpkgs.nixlore.dev>
In-Reply-To: <41310@nixpkgs.nixlore.dev>
References: <41310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41310#issuecomment-393508895
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41310&attempt_id=377af7e0-aaa7-47c8-aa2c-9a6440a4ad1d)

The following builds were skipped because they don't evaluate on x86_64-linux: pythonPackages.amazon_kclpy, python3Packages.amazon_kclpy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.amazon_kclpy: init at 1.5.0
Date: Thu, 31 May 2018 12:05:38 +0000
Message-ID: <41310.c393508835@nixpkgs.nixlore.dev>
In-Reply-To: <41310@nixpkgs.nixlore.dev>
References: <41310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41310#issuecomment-393508835
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.41310&attempt_id=699aa22b-4021-464d-88c8-80fdc4a5aefc)

The following builds were skipped because they don't evaluate on x86_64-darwin: pythonPackages.amazon_kclpy, python3Packages.amazon_kclpy

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnfree = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


```

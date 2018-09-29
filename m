From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pystemd: init at 0.5.0
Date: Sat, 29 Sep 2018 19:12:11 +0000
Message-ID: <47517.c425668993@nixpkgs.nixlore.dev>
In-Reply-To: <47517@nixpkgs.nixlore.dev>
References: <47517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47517#issuecomment-425668993
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47517&attempt_id=c5e7454c-3fed-455e-85a3-0a23c91d29e5)

The following builds were skipped because they don't evaluate on x86_64-darwin: python36Packages.pystemd, python27Packages.pystemd

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

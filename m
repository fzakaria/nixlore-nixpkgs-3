From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] build-idris-package: add ipkgName
Date: Tue, 18 Sep 2018 19:57:07 +0000
Message-ID: <43735.c422529690@nixpkgs.nixlore.dev>
In-Reply-To: <43735@nixpkgs.nixlore.dev>
References: <43735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43735#issuecomment-422529690
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No attempt on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43735&attempt_id=11f2c83b-be39-4448-9194-159073541442)

The following builds were skipped because they don't evaluate on aarch64-linux: idrisPackages.lightyear, idrisPackages.http

Partial log (click to expand)
```

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.


```

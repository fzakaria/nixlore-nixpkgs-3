From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustPackage: add verifyCargoDeps option
Date: Sun, 25 Aug 2019 13:36:37 +0000
Message-ID: <67387.c524631055@nixpkgs.nixlore.dev>
In-Reply-To: <67387@nixpkgs.nixlore.dev>
References: <67387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67387#issuecomment-524631055
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it works quite nicely. Here is how it looks like when the cargoSha256 is out of date:

```
ERROR: cargoSha256 is out of date.

Cargo.lock is not the same in /nix/store/918210cgpvkhkzx5kjgysb4095dhnqlw-mdsh-0.1.4-vendor.

To fix the issue:
1. Use "1111111111111111111111111111111111111111111111111111" as the cargoSha256 value
2. Build the derivation and wait it to fail with a hash mismatch
3. Copy the 'got: sha256:' value back into the cargoSha256 field

builder for '/nix/store/vg7azjks6q3c4nk94y1br8my2h2845gd-mdsh-0.1.4.drv' failed with exit code 1
error: build of '/nix/store/vg7azjks6q3c4nk94y1br8my2h2845gd-mdsh-0.1.4.drv' failed
```

I am almost tempted to migrate all the packages to use this feature.

Having to update the cargoSha256 a bit more frequently is probably preferable than having them out of sync because the package maintainer forgot to update it.

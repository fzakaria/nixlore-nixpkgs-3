From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [18.09] set min version back to 1.11
Date: Sat, 08 Sep 2018 23:41:08 +0000
Message-ID: <46401.c419680167@nixpkgs.nixlore.dev>
In-Reply-To: <46401@nixpkgs.nixlore.dev>
References: <46401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46401#issuecomment-419680167
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For reference: The 2 IRC users that had trouble updating to Nix 2.0:
- floop, 2018-09-06, [logs](https://logs.nix.samueldr.com/nixos/2018-09-06#1536265160-1536266815;), https://github.com/NixOS/nixpkgs/pull/46207
- gudea, 2018-09-08, [logs](https://logs.nix.samueldr.com/nixos/2018-09-08#1536428585-1536431006;), https://github.com/NixOS/nixpkgs/issues/46387

Also: A Nix 2.0 nix.conf apparently isn't backwards compatible with one for Nix 1.x. The second user received an additional error because of that when they tried to use the Nix 2.0 client on their NixOS 17.09 system. Inlined pastebin of their error:
```
√ nix upgrade-nix
[0.0 MiB DL] downloading 'https://github.com/NixOS/nixpkgs/raw/master/nixos/modules/installer/tools/nix-fallback-paths.nix'warning: unknown setting 'signed-binary-caches'
[0.0 MiB DL]
warning: unknown setting 'signed-binary-caches'
replacing old 'nix-2.1.1'
installing 'nix-2.1.1'
building path(s) ‘/nix/store/q37gn45a3ylpjghkfcvnla7hs5yg1jym-user-environment’
error: unsupported builtin function ‘buildenv’
builder for ‘/nix/store/ddq105fnqkda93kdl4p436h96c4fan5c-user-environment.drv’ failed with exit code 1
error: build of ‘/nix/store/ddq105fnqkda93kdl4p436h96c4fan5c-user-environment.drv’ failed
error: program '/nix/store/h180y3n5k1ypxgm1pcvj243qix5j45zz-nix-2.1.1/bin/nix-env' failed with exit code 100
```

Yes, I think that's the error you get when you try to use `nix upgrade-nix` with an older daemon running.

The whole daemon/client mismatch confusion should really be dealt with better in general if we're forcing people to upgrade.

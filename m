From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: rc5 -> release
Date: Fri, 08 May 2020 11:57:22 +0000
Message-ID: <83350.c625780698@nixpkgs.nixlore.dev>
In-Reply-To: <83350@nixpkgs.nixlore.dev>
References: <83350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83350#issuecomment-625780698
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like the `lldb` installed by `nix` picks up the `python3` from the path. This seems odd. It picks up
```
ggreif@vm-ggreif:~/llvm-project/lldb$ which python3
/usr/bin/python3
ggreif@vm-ggreif:~/llvm-project/lldb$ python3 --version
Python 3.7.5
```
on my machine.

After doing `nix-env -i python3-3.7.7` executing `script` in `lldb` started working for me.

So I guess we should specify a `python3`-dependency into the `nix`-expression for `lldb`. What do you think? @DieGoldeneEnte

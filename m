From: "deliciouslytyped" <deliciouslytyped@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting readline in lldb site-packages
Date: Tue, 12 May 2020 10:55:40 +0000
Message-ID: <87657.c627268414@nixpkgs.nixlore.dev>
In-Reply-To: <87657@nixpkgs.nixlore.dev>
References: <87657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87657#issuecomment-627268414
X-GitHub-Login: deliciouslytyped
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note this is with llvmPackages_10 which has a python3.7 binding for lldb;
```
nix-shell -I nixpkgs=channel:nixos-unstable -p "python37.withPackages (p: [ p.pudb ])" lldb --run 'PYTHONPATH="$PYTHONPATH":$(nix-build -I nixpkgs=channel:nixos-unstable --no-link "<nixpkgs>" -A "llvmPackages_10.lldb")/lib/python2.7/site-packages python -c "import pudb; pu.db"'
```
does not reproduce on unstable, but at least the error is documented now.
There is no readline.so in `:$(nix-build -I nixpkgs=channel:nixos-unstable --no-link "<nixpkgs>" -A "llvmPackages_10.lldb")/lib/python2.7/site-packages`.

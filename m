From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic build fail: [genericBuild: command not found]
Date: Sat, 09 Apr 2022 01:16:31 +0000
Message-ID: <61486.c1093553314@nixpkgs.nixlore.dev>
In-Reply-To: <61486@nixpkgs.nixlore.dev>
References: <61486@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61486#issuecomment-1093553314
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As of https://github.com/NixOS/nixpkgs/pull/162374, which is included in https://github.com/NixOS/nixpkgs/pull/160733, it is now possible to compile many haskell packages statically:

```console
$ nix-build -E 'with import ./. {}; pkgsStatic.haskellPackages.print-console-colors'
$ file ./result/bin/print-console-colors 
./result/bin/print-console-colors: ELF 64-bit LSB executable, x86-64, version 1 (SYSV), statically linked, stripped
```

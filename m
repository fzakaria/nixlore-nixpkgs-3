From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Mon, 14 Jun 2021 16:21:11 +0000
Message-ID: <49526.c860815683@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-860815683
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround doesn't work anymore on 21.05:

```shell
$ cat cross-compile-shell.nix 
{ nixpkgs ? fetchTarball "https://github.com/NixOS/nixpkgs/archive/0f8f64b54ed07966b83db2f20c888d5e035012ef.tar.gz"
, pkgs ? (import nixpkgs {}).pkgsCross.aarch64-multiplatform
}:

pkgs.callPackage ({ mkShell, zlib, pkg-config }: mkShell {
  nativeBuildInputs = [ pkg-config ];
  buildInputs = [ zlib ];
}) {}

$ nix-shell cross-compile-shell.nix --run "pkg-config"
/tmp/nix-shell-492070-0/rc: line 1: pkg-config: command not found
```

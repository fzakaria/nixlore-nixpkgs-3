From: "matta" <matta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Git and SSL do not work in nix-shell
Date: Mon, 12 Sep 2022 20:33:28 +0000
Message-ID: <64212.c1244404378@nixpkgs.nixlore.dev>
In-Reply-To: <64212@nixpkgs.nixlore.dev>
References: <64212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64212#issuecomment-1244404378
X-GitHub-Login: matta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I landed here first via a websearch of "nixpkgs git ssl github" I thought I'd say that as of today including both `pkgs.git` and `pkgs.cacert` in my `shell.nix` was enough to teach `cmake` and `git` to successfully fetch repos from github, even when using `nix-shell --pure`. I am using nixpkgs on a Debian Testing host.

I.e. when I have this as my `shell.nix`:
```nix
{ pkgs ? import <nixpkgs> { } }:
pkgs.mkShell {
  nativeBuildInputs = [
    pkgs.cmake
    pkgs.ninja
    pkgs.clang_14
    pkgs.gcc12

    pkgs.cacert  # git needs this to interact with github
    pkgs.git
  ];
}
```
Then a pure shell shows this:
```bash
[nix-shell:~/notrelevant]$ env | grep crt
SYSTEM_CERTIFICATE_PATH=/nix/store/ahz1n1ykc5gjizmb3yrbbk15pv3fjrky-nss-cacert-3.80/etc/ssl/certs/ca-bundle.crt
NIX_SSL_CERT_FILE=/nix/store/ahz1n1ykc5gjizmb3yrbbk15pv3fjrky-nss-cacert-3.80/etc/ssl/certs/ca-bundle.crt
SSL_CERT_FILE=/nix/store/ahz1n1ykc5gjizmb3yrbbk15pv3fjrky-nss-cacert-3.80/etc/ssl/certs/ca-bundle.crt
```
Related issues: https://github.com/NixOS/nix/issues/795, https://github.com/NixOS/nixpkgs/issues/3382 (especially https://github.com/NixOS/nixpkgs/issues/3382#issuecomment-513596055).

From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gradle: `nix-build` failed but `nix-shell --run ` buildPhase commands success.
Date: Sun, 13 May 2018 08:16:31 +0000
Message-ID: <40423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40423
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I try to build a kotlin [project](https://github.com/jmerle/cg-local-app) using gradle with following `default.nix`

~~~~
with (import <nixpkgs> {});

stdenv.mkDerivation rec {
  name = "myjava";
  src = ./.;
  buildInputs = [ oraclejdk gradle kotlin ];

  buildPhase = ''
    gradle clean
    gradle wrap
    ./gradlew build
  '';
}
~~~~

when I run nix-build it failed

~~~~
[wizzup@ cg-local-app](master)$ nix-build
these derivations will be built:
  /nix/store/myam05fpy5fxrk45hj4rk7wly3y07vdp-myjava.drv
building '/nix/store/myam05fpy5fxrk45hj4rk7wly3y07vdp-myjava.drv'...
unpacking sources
unpacking source archive /nix/store/ci10q68kfw9ba9nbqy7s5y297ka9hvkc-cg-local-app
source root is cg-local-app
patching sources
configuring
no configure script, doing nothing
building

FAILURE: Build failed with an exception.

* What went wrong:
Failed to load native library 'libnative-platform.so' for Linux amd64.

* Try:
Run with --stacktrace option to get the stack trace. Run with --info or --debug option to get more log output. Run with --scan to get full insights.

* Get more help at https://help.gradle.org
builder for '/nix/store/myam05fpy5fxrk45hj4rk7wly3y07vdp-myjava.drv' failed with exit code 1
error: build of '/nix/store/myam05fpy5fxrk45hj4rk7wly3y07vdp-myjava.drv' failed

~~~~
but when I repeat the same commands using nix-shell it success

~~~~
[wizzup@ cg-local-app](master)$ nix-shell --run 'gradle clean && gradle wrap && ./gradlew build'
> Task :clean

BUILD SUCCESSFUL in 2s
1 actionable task: 1 executed
> Task :wrapper UP-TO-DATE

BUILD SUCCESSFUL in 0s
1 actionable task: 1 up-to-date
> Task :compileKotlin
> Task :compileJava NO-SOURCE
> Task :processResources
> Task :classes
> Task :jar
> Task :startScripts
> Task :distTar
> Task :distZip
> Task :assemble
> Task :compileTestKotlin NO-SOURCE
> Task :compileTestJava NO-SOURCE
> Task :processTestResources NO-SOURCE
> Task :testClasses UP-TO-DATE
> Task :test NO-SOURCE
> Task :check UP-TO-DATE
> Task :build

BUILD SUCCESSFUL in 11s
6 actionable tasks: 6 executed
~~~~

How can I use nix-build with gradle?

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09pre139651.6db7f92cc2a (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre139651.6db7f92cc2a"`
 - channels(wizzup): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40423

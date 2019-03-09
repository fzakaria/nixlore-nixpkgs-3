From: "ThomasMader" <ThomasMader@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: clang does not add executable rights to an existing output file on macOS
Date: Sat, 09 Mar 2019 14:02:32 +0000
Message-ID: <57120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57120
X-GitHub-Login: ThomasMader
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This is the continuation for the problem in https://github.com/NixOS/nixpkgs/pull/55998#issuecomment-465327570.
cc @veprbl 

The problem is that clang and gcc on macOS doesn't add executable rights if the output file was already created without executable rights.

### Steps to reproduce

cd /tmp
touch executableTest
echo "int main() {}" > executableTest.c
nix-shell -p clang --pure --run "clang executableTest.c -o executableTest"
./executableTest

It works with gcc but still not with clang if I checkout nixpkgs master at 84be644f87493ab5bc874580c1d45d7635d6547f go into the checkout directory and do the following:

cd /tmp
touch executableTest
echo "int main() {}" > executableTest.c
nix-shell -p gcc --pure --run "gcc executableTest.c -o executableTest"
./executableTest

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.2.0, macOS 10.14.3`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(thomad): `"nixpkgs-19.03pre171497.cc1fa81489e"`
 - nixpkgs: `/Users/thomad/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57120

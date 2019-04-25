From: "memberbetty" <memberbetty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: futures-3.2.0 not supported for interpreter python3.7
Date: Thu, 25 Apr 2019 10:23:52 +0000
Message-ID: <60203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60203
X-GitHub-Login: memberbetty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`nix-shell -I 'nixpkgs=./nixpkgs' --pure --show-trace` with nixpkgs containing 92f96b51d15, with:

default.nix:
```
with import <nixpkgs> {};
stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = name; paths = buildInputs; };
  builder = builtins.toFile "builder.sh" ''
    source $stdenv/setup; ln -s $env $out
  '';
  buildInputs = [
    (python37.withPackages(ps: with ps;[requests jinja2 docopt google_api_python_client google-auth-httplib2 google-auth-oauthlib]))
    which
    zip
  ];
}
```
results in:
```
error: while evaluating the attribute 'buildInputs' of the derivation 'env' at /foo/default.nix:3:3:
while evaluating the attribute 'passAsFile' of the derivation 'python3-3.7.2-env' at /foo/nixpkgs/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating 'requiredPythonModules' at /foo/nixpkgs/pkgs/top-level/python-packages.nix:83:27, called from /foo/nixpkgs/pkgs/development/interpreters/python/wrapper.nix:14:13:
while evaluating 'unique' at /foo/nixpkgs/lib/lists.nix:630:12, called from /foo/nixpkgs/pkgs/top-level/python-packages.nix:85:6:
while evaluating 'unique' at /foo/nixpkgs/lib/lists.nix:630:12, called from /foo/nixpkgs/lib/lists.nix:636:14:
while evaluating 'unique' at /foo/nixpkgs/lib/lists.nix:630:12, called from /foo/nixpkgs/lib/lists.nix:636:14:
while evaluating 'unique' at /foo/nixpkgs/lib/lists.nix:630:12, called from /foo/nixpkgs/lib/lists.nix:636:14:
while evaluating 'unique' at /foo/nixpkgs/lib/lists.nix:630:12, called from /foo/nixpkgs/lib/lists.nix:636:14:
while evaluating 'unique' at /foo/nixpkgs/lib/lists.nix:630:12, called from /foo/nixpkgs/lib/lists.nix:636:14:
while evaluating 'unique' at /foo/nixpkgs/lib/lists.nix:630:12, called from /foo/nixpkgs/lib/lists.nix:636:14:
while evaluating anonymous function at /foo/nixpkgs/lib/lists.nix:139:16, called from undefined position:
while evaluating the attribute 'outPath' at /foo/nixpkgs/lib/customisation.nix:150:7:
while evaluating the attribute 'nativeBuildInputs' of the derivation 'python3.7-google-auth-oauthlib-0.2.0' at /foo/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:73:3:
while evaluating 'getOutput' at /foo/nixpkgs/lib/attrsets.nix:464:23, called from undefined position:
while evaluating 'callPackageWith' at /foo/nixpkgs/lib/customisation.nix:108:35, called from /foo/nixpkgs/pkgs/top-level/python-packages.nix:2652:13:
while evaluating 'makeOverridable' at /foo/nixpkgs/lib/customisation.nix:67:24, called from /foo/nixpkgs/lib/customisation.nix:112:8:
while evaluating anonymous function at /foo/nixpkgs/pkgs/development/python-modules/futures/default.nix:1:1, called from /foo/nixpkgs/lib/customisation.nix:69:12:
while evaluating 'makeOverridablePythonPackage' at /foo/nixpkgs/pkgs/top-level/python-packages.nix:31:37, called from /foo/nixpkgs/pkgs/development/python-modules/futures/default.nix:3:1:
while evaluating 'makeOverridable' at /foo/nixpkgs/lib/customisation.nix:67:24, called from /foo/nixpkgs/pkgs/top-level/python-packages.nix:33:12:
while evaluating anonymous function at /foo/nixpkgs/pkgs/development/interpreters/python/build-python-package.nix:30:1, called from /foo/nixpkgs/lib/customisation.nix:69:12:
while evaluating anonymous function at /foo/nixpkgs/pkgs/development/interpreters/python/mk-python-derivation.nix:17:1, called from /foo/nixpkgs/pkgs/development/interpreters/python/build-python-package.nix:48:4:
futures-3.2.0 not supported for interpreter python3.7
```
The expected result is no such error.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/60203

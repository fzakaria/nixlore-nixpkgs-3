From: "nagisa" <nagisa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildBazelPackage does not work with sandbox for projects with external dependencies
Date: Mon, 20 May 2019 17:43:33 +0000
Message-ID: <61760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61760
X-GitHub-Login: nagisa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Given a builder with sandbox enabled and a project with [external dependencies](https://docs.bazel.build/versions/master/external.html), `buildBazelPackage` will fail to build packages during its fetch "phase".

This is because sandbox disables network access, while the `bazel fetch` command will attempt to access network for each relevant `http_archive` rule.

An error will look like this:

```
ERROR: error loading package '': Encountered error while reading extension file 'closure/defs.bzl': no such package '@io_bazel_rules_closure//closure': Error downloading [https://mirror.bazel.build/github.com/bazelbuild/rules_closure/archive/dbb96841cc0a5fb2664c37822803b06dab20c7d1.tar.gz, https://github.com/bazelbuild/rules_closure/archive/dbb96841cc0a5fb2664c37822803b06dab20c7d1.tar.gz] to /build/output/external/io_bazel_rules_closure/dbb96841cc0a5fb2664c37822803b06dab20c7d1.tar.gz: All mirrors are down: [Unknown host: github.com, Unknown host: mirror.bazel.build]
```

### Steps to reproduce

Try building [this](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/tensorflow/default.nix) derivation.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.9, NixOS, 19.09pre178158.8141d5b21cd (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre178158.8141d5b21cd"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61760

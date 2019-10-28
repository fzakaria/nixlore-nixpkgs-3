From: "lavoiesl" <lavoiesl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: snappy does not provide a pkg-config
Date: Mon, 28 Oct 2019 16:40:17 +0000
Message-ID: <72179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72179
X-GitHub-Login: lavoiesl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Because snappy does not install a pkgconfig file, you can't take snappy as a buildInput, packages will never find it.

**To Reproduce**
```
$ nix-shell -p snappy snappy.dev
[nix-shell:~]$ pkg-config --debug --libs snappy
Error printing enabled by default due to use of output options besides --exists, --atleast/exact/max-version or --list-all. Value of --silence-errors: 0
Error printing enabled
Adding virtual 'pkg-config' package to list of known packages
Looking for package 'snappy'
Looking for package 'snappy-uninstalled'
Package snappy was not found in the pkg-config search path.
Perhaps you should add the directory containing `snappy.pc'
to the PKG_CONFIG_PATH environment variable
No package 'snappy' found
```

**Expected behavior**
```
$ pkg-config snappy --libs
-L/nix/store/hknzbw87dnmz7zq0lf99vjf7bf2l2hps-snappy-1.1.7/lib -lsnappy
$ pkg-config snappy --cflags
-I/nix/store/z67qhiawswr2jq1p71r4f2987czx3slh-snappy-1.1.7-dev/include
```

**Metadata**
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.0.0, macOS 10.15`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(seb): `"nixpkgs-20.03pre197736.91d5b3f07d2"`
 - nixpkgs: `/Users/seb/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
attribute: snappy.dev
# a list of nixos modules affected by the problem
module:
```

cc @wkennington @viric

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72179

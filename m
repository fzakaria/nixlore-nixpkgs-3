From: "jagajaga" <jagajaga@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't update rust pkg
Date: Thu, 25 Feb 2016 10:02:08 +0000
Message-ID: <13442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13442
X-GitHub-Login: jagajaga
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to update `rustfmt`. Updated sha and rev, trying to install and getting:

```
jaga $ nix-env -i rustfmt-git -f $NIXPKGS_ALL
installing ‘rustfmt-git-2016-02-15’
these derivations will be built:
  /nix/store/3j740pmj8nrn3xq78gjs2jzyszj0kcad-rustfmt-git-2016-02-15-fetch.drv
  /nix/store/cln12rywykw5d20z42kkymma5q3zbfvi-rustfmt-git-2016-02-15.drv
building path(s) ‘/nix/store/b5piklx0f3i6vnxm5h4qy2d3wndjw97x-rustfmt-git-2016-02-15-fetch’
unpacking sources
unpacking source archive /nix/store/jgfdzlznx1kvccxb00znf881i442rgrc-rustfmt-65bc5c242de86f0651b34fd913ca338a880696e8-src
source root is rustfmt-65bc5c242de86f0651b34fd913ca338a880696e8-src
installing
Fetching /tmp/nix-build-rustfmt-git-2016-02-15-fetch.drv-0/rustfmt-65bc5c242de86f0651b34fd913ca338a880696e8-src to /nix/store/b5piklx0f3i6vnxm5h4qy2d3wndjw97x-rustfmt-git-2016-02-15-fetch
Using rust registry from /nix/store/1habkfr79gsa8pgwb2qrs57nsdy14z6n-rustRegistry-2016-02-25-a43392d
    Updating registry `file:///nix/store/1habkfr79gsa8pgwb2qrs57nsdy14z6n-rustRegistry-2016-02-25-a43392d`
 Downloading rustc-serialize v0.3.16 (registry file:///nix/store/1habkfr79gsa8pgwb2qrs57nsdy14z6n-rustRegistry-2016-02-25-a43392d)
unable to get packages from source

Caused by:
  failed to download package `rustc-serialize v0.3.16 (registry file:///nix/store/1habkfr79gsa8pgwb2qrs57nsdy14z6n-rustRegistry-2016-02-25-a43392d)` from https://crates.io/api/v1/crates/rustc-serialize/0.3.16/download

Caused by:
  Problem with the SSL CA cert (path? access rights?)
/nix/store/zn676by0m8f7z4js1cq4appx2j87gyqc-stdenv/setup: line 124: showBuildStats: unbound variable
builder for ‘/nix/store/3j740pmj8nrn3xq78gjs2jzyszj0kcad-rustfmt-git-2016-02-15-fetch.drv’ failed with exit code 101
cannot build derivation ‘/nix/store/cln12rywykw5d20z42kkymma5q3zbfvi-rustfmt-git-2016-02-15.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/cln12rywykw5d20z42kkymma5q3zbfvi-rustfmt-git-2016-02-15.drv’ failed
```

cc @wizeman @globin @madjar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13442

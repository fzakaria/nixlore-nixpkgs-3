From: "cswank" <cswank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nix-shell error for go environment
Date: Mon, 23 Feb 2015 15:03:05 +0000
Message-ID: <6538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6538
X-GitHub-Login: cswank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to follow the example from https://www.blogger.com/comment.g?blogID=32054652&postID=2680995835029709788&page=1&token=1424702385950 and ran into an error.  It was my first day messing with nix-shell so maybe user error, I'm not sure.  Here is the error output:
```
code.google.com/p/go.text/collate
code.google.com/p/go.text/collate/build
runtime/cgo
go install runtime/cgo: open /nix/store/8pl62z9jizl283big2c012xxvchilzas-go-    1.4.1/share/go/pkg/darwin_amd64/runtime/cgo.a: permission denied
builder for ‘/nix/store/kvd4b7jk8k5qwgmylv2yw3hhy5zgi90f-go1.4-go.text-024681b033be.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/bdnvw22dasac55lvirdxfncdrlxwsxyp-go1.4-go.net-3338d5f109e9.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/bdnvw22dasac55lvirdxfncdrlxwsxyp-go1.4-go.net-3338d5f109e9.drv’ failed
/Users/craigswank/.nix-profile/bin/nix-shell: failed to build all dependencies
```
And  my default.nix:
```
with import <nixpkgs> {}; with goPackages;

buildGoPackage rec {
  name = "gavels";
  buildInputs = [ net osext ];
  goPackagePath = "bitbucket.org/cswank/gavels";
}
```
I'm doing all this on os x 10.10.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6538

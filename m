From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: libcbor doesn't install their `pkgconfig` files correctly
Date: Fri, 24 Apr 2020 11:53:35 +0000
Message-ID: <85932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85932
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Packages depending on libcbor can not be built  as `pkgconfig` files seem installed in the wrong place. So things depending on it don't work properly.

 We need to patch the `make install` step I think?  it seems to be installing it in `$out/$out` instead of in `$out`

**To Reproduce**
```
$ nix-build  '<nixpkgs>' -A libcbor && find result/
/nix/store/7hm6jjs84za1sjaxyvyb6gfr4pscy6zd-libcbor-unstable-2019-07-25
result/
result/include
result/include/cbor
result/include/cbor/arrays.h
result/include/cbor/bytestrings.h
result/include/cbor/callbacks.h
result/include/cbor/common.h
result/include/cbor/configuration.h
result/include/cbor/data.h
result/include/cbor/encoding.h
result/include/cbor/floats_ctrls.h
result/include/cbor/internal
result/include/cbor/internal/builder_callbacks.h
result/include/cbor/internal/encoders.h
result/include/cbor/internal/loaders.h
result/include/cbor/internal/memory_utils.h
result/include/cbor/internal/stack.h
result/include/cbor/internal/unicode.h
result/include/cbor/ints.h
result/include/cbor/maps.h
result/include/cbor/serialization.h
result/include/cbor/streaming.h
result/include/cbor/strings.h
result/include/cbor/tags.h
result/include/cbor.h
result/lib
result/lib/libcbor.so
result/lib/libcbor.so.0.5.0
result/nix
result/nix/store
result/nix/store/7hm6jjs84za1sjaxyvyb6gfr4pscy6zd-libcbor-unstable-2019-07-25
result/nix/store/7hm6jjs84za1sjaxyvyb6gfr4pscy6zd-libcbor-unstable-2019-07-25/lib
result/nix/store/7hm6jjs84za1sjaxyvyb6gfr4pscy6zd-libcbor-unstable-2019-07-25/lib/pkgconfig
result/nix/store/7hm6jjs84za1sjaxyvyb6gfr4pscy6zd-libcbor-unstable-2019-07-25/lib/pkgconfig/libcbor.pc
```
**Expected behavior**
`pkg-config` should be able to understand `libcbor` and it currently can't as it can't find the `libcbor.pc` file

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85932

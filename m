From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-push fails on Darwin when build-use-chroot = true
Date: Sat, 07 Nov 2015 01:47:22 +0000
Message-ID: <10853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10853
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(I filed this bug on `nix` as well but I'm not getting any traction there. See https://github.com/NixOS/nix/issues/673. Anyway, it's not clear to me where this should be filed so I'll try here as well.)

I use Nix on several OS X machines, all with an identical environment, so I've recently been building packages on one of them and then pushing the binary packages to my own binary cache, so that the other machines can simply download and install them directly. The relevant part of the script looks like this:

`nix-push --dest ~/Documents/nix-binary-cache/ --link --url-prefix http://nix-binary-cache.drewhess.com/ $(nix-instantiate '<nixpkgs>' -A meta-env)`

(`meta-env` is the collection of all the packages I use in my environment, so that I can rebuild them with a single `nix-env` command.)

I've switched to the new Darwin pure stdenv and sandboxed builds. That all works great and I was able to rebuild my whole environment from scratch successfully. However, now the binary cache script fails on the `nix-push` step like so:
``` shell
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
warning: you did not specify ‘--add-root’; the result might be removed by the garbage collector
building compressed archives...
...
  /nix/store/znd6apsyigf80vzyxg5651ip345fzxay-bash43-033
  /nix/store/zsifjqz8x8r2w5wb7379d00hbqv5pzhh-nss-3.20.1.tar.gz
  /nix/store/zzxwmlxqygvi1micr7715xfnw33l4y8q-Libc-997.90.3
building path(s) ‘/nix/store/c5q2ry5qmgb0wh000lz9vfrinf5ks6s4-nar’
dyld: Library not loaded: /usr/lib/system/libcache.dylib
  Referenced from: /nix/store/v81lhzyangi203cgbx1w82dxscmlgyqf-Libsystem-1197.1.1/lib/libSystem.dylib
  Reason: no suitable image found.  Did find:
    /usr/lib/system/libcache.dylib: stat() failed with errno=1
builder for ‘/nix/store/01rphiz5ppz5g38sivx24949013xd6dk-nar.drv’ failed due to signal 5 (Trace/BPT trap: 5)
error: build of ‘/nix/store/01rphiz5ppz5g38sivx24949013xd6dk-nar.drv’ failed
nix-build failed: 25600 at /Users/dhess/.nix-profile/bin/nix-push line 168.
```
If I remove `build-use-chroot = true` from my `nix.conf`, it appears to work but starts a full rebuild of `meta-env`, which is obviously not what I want.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10853

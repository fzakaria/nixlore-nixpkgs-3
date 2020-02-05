From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/60] glibc: 2.27 -> 2.30 WIP
Date: Wed, 05 Feb 2020 10:54:27 +0000
Message-ID: <66528.c582351637@nixpkgs.nixlore.dev>
In-Reply-To: <66528@nixpkgs.nixlore.dev>
References: <66528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66528#issuecomment-582351637
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I worked around that by `enableLTO = !stdenv.isi686;` which sounds acceptable to me.  Interested parties can improve that later. I suspect update of bootstrapping tarballs would _not_ be involved in this issue anyway...

OK, let's take the easier way: c5aabb0d60 from 19.09.  This time I re-tested _full_ stdenv bootstrap on these three platforms.

@peti: I heard you have credentials for tarballs.nixos.org &ndash; can you upload these for us?

#### We need to upload:
EDIT: I forgot to mention (again) that you can directly `nix build /nix/store/this-path` to get those below from cache.nixos.org.
- `/nix/store/21zzaia2nca8p5vpcrklrdqlj843q2wf-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz` -> http://tarballs.nixos.org/stdenv-linux/x86_64/c5aabb0d603e2c1ea05f5a93b3be82437f5ebf31/bootstrap-tools.tar.xz
- `/nix/store/l1r0lyzdr2n5qqz68rwxnh71qjd5s4ay-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz` -> http://tarballs.nixos.org/stdenv-linux/i686/c5aabb0d603e2c1ea05f5a93b3be82437f5ebf31/bootstrap-tools.tar.xz
- `/nix/store/fwrp466vixrzc63l4kvlslalfsxkjnvk-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz` -> http://tarballs.nixos.org/stdenv-linux/aarch64/c5aabb0d603e2c1ea05f5a93b3be82437f5ebf31/bootstrap-tools.tar.xz
- _optionally_ also relocate this one without changing &ndash; we have aarch64 among officially supported platforms, so better not fetch it from some private server (though you'll typically substitute it from binary cache anyway)
  `/nix/store/y5kymk0pdj7pszxskf9xazg5825alizg-busybox` -> http://tarballs.nixos.org/stdenv-linux/aarch64/bb3ef8a95c9659596b8a34d27881cd30ffea2f9f/busybox  (EDIT: fixed typo in URL)

#### Evidence
... that we're not switching to something suspicious.  (Bootstrapping is sensitive; see e.g. classic "Trusting Trust".)

```bash
## It is official 19.09-included commit
git checkout c5aabb0d60
git branch --contains | grep release-19.09

## Verify that /nix/store paths match
for system in x86_64-linux i686-linux aarch64-linux; do
    cat "$(nix-build pkgs/top-level/release.nix -Q -A stdenvBootstrapTools.${system}.dist)"/nix-support/hydra-build-products
done | grep tarball 2>/dev/null
# file tarball /nix/store/21zzaia2nca8p5vpcrklrdqlj843q2wf-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz
# file tarball /nix/store/l1r0lyzdr2n5qqz68rwxnh71qjd5s4ay-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz
# file tarball /nix/store/fwrp466vixrzc63l4kvlslalfsxkjnvk-stdenv-bootstrap-tools/on-server/bootstrap-tools.tar.xz

## The optional re-upload without changing:
nix-build pkgs/stdenv/linux/bootstrap-files/aarch64.nix -A busybox
# copying path '/nix/store/y5kymk0pdj7pszxskf9xazg5825alizg-busybox' from 'https://cache.nixos.org'...
# /nix/store/y5kymk0pdj7pszxskf9xazg5825alizg-busybox
```

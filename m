From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: depending on derivation (built with Meson): derivation not added to PKG_CONFIG_PATH; derivation's own PKG_CONFIG_PATH not inherited
Date: Sun, 05 Aug 2018 18:19:21 +0000
Message-ID: <44515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44515
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
1. dependency chain:
- xdpacket, derivation: <https://github.com/siriobalmelli/xdpacket/blob/sirio/default.nix>
- depends on nonlibc, derivation: <https://github.com/siriobalmelli/nonlibc/blob/sirio/default.nix>
- nonlibc depends on [liburcu](http://liburcu.org/) in nixpkgs

2. nonlibc builds correctly, seeing liburcu in PKG_CONFIG_PATH; [see 'Nonlibc build is OK' below](#nonlibc-build-is-ok)

3. xdpacket build sees nonlibc referenced in these environment variables:
  - HOST_PATH
  - buildInputs
  - nonlibc
  - NIX_TARGET_CFLAGS_COMPILE
  - NIX_CFLAGS_COMPILE
  - _PATH
  - PATH
... but unfortunately PKG_CONFIG_PATH is not in this list.
[details in 'xdpacket build not ok' below](#xdpacket-build-not-ok)

4. xdpacket does *not* see liburcu referenced anywhere.

5. My *understanding* of [the documentation](https://nixos.org/nixpkgs/manual/#idm140737317717232) saying *"run-time dependencies are taken from the top level attribute set"* is [the `inherit` statement here](https://github.com/siriobalmelli/nonlibc/blob/437efd468bc648f789e2cc7c819fb04ed57a858b/default.nix#L42) ... did I get that correctly?

6. both derivations build with [Meson](https://mesonbuild.com/)

7. In the derivation for xdpacket, I am importing nonlibc by:
  - [taking it as an input argument](https://github.com/siriobalmelli/xdpacket/blob/bbde945be294c7880f0e320f168d2baebd31df9a/default.nix#L11)
  - [adding to `buildInputs`](https://github.com/siriobalmelli/xdpacket/blob/bbde945be294c7880f0e320f168d2baebd31df9a/default.nix#L39)
  - [inheriting inside the derivation](https://github.com/siriobalmelli/xdpacket/blob/bbde945be294c7880f0e320f168d2baebd31df9a/default.nix#L48)
I am uncertain which one of these is preferable ... but even all 3 possible approaches do not seem to accomplish the desired effect.

8. I have tried many Google searches, there seems to be no mention of a method to explicitly declare additions to pkgconfig path for anyone inheriting/importing a derivation.

### Expected Behavior
Importing `nonlibc`:

1. adds `/nix/store/[nonlibc]/lib/x86_64-linux-gnu/pkgconfig` to PKG_CONFIG_PATH
1. add all *dependencies* of nonlibc (e.g. liburcu) to PKG_CONFIG_PATH as well,
without the importer having to declare them.

### Steps to reproduce
```bash
mkdir ~/pandora && cd ~/pandora
git clone https://github.com/siriobalmelli/nonlibc.git
cd nonlibc && nix-build && cd ..
git clone https://github.com/siriobalmelli/xdpacket.git
cd xdpacket
nix-build -I ~/pandora
```
## Technical details
```bash
sirio@container:~/nonlibc$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/m2mwfr63zh28wxy6zzmgns4vhjmyw0p1-nix-info
copying path '/nix/store/m2mwfr63zh28wxy6zzmgns4vhjmyw0p1-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.0-29-generic, Ubuntu, 18.04.1 LTS (Bionic Beaver)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(sirio): `"nixpkgs"`
 - channels(root): `""`
 - nixpkgs: `/home/sirio/.nix-defexpr/channels/nixpkgs`

sirio@container:~/nonlibc$ 
```
Also note the full travis output of both builds:

1. [nonlibc build](https://travis-ci.org/siriobalmelli/nonlibc/builds/412361280)
1. [xdpacket build](https://travis-ci.org/siriobalmelli/xdpacket/builds/412361152)

### Nonlibc build is OK
`nix-shell` in nonlibc gives:
```bash
sirio@container:~/nonlibc$ pkg-config --modversion liburcu
Package liburcu was not found in the pkg-config search path.
Perhaps you should add the directory containing `liburcu.pc'
to the PKG_CONFIG_PATH environment variable
No package 'liburcu' found
sirio@container:~/nonlibc$ echo $PKG_CONFIG_PATH

sirio@container:~/nonlibc$ nix-shell

[nix-shell:~/nonlibc]$ pkg-config --modversion liburcu
0.10.1

[nix-shell:~/nonlibc]$ echo $PKG_CONFIG_PATH
/nix/store/1g97qw2czbakl2crdkbgmqhsffmqfb7b-liburcu-0.10.1/lib/pkgconfig:/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/lib/pkgconfig:/nix/store/b46xsr24d671qymr5wbnyznka7y7v1wg-dpkg-1.19.0.5/lib/pkgconfig:/nix/store/p2vw003g0czpdpclbqsjjmcia11xci86-rpm-4.14.1-dev/lib/pkgconfig:/nix/store/n17a3q4npsvg7wvchf96ayg1a8dmk85y-popt-1.16/lib/pkgconfig:/nix/store/j20xyf0cbv81s5y1zc91wzwamkg7di0i-nss-3.38-dev/lib/pkgconfig:/nix/store/f28n054prjz3hrl4q773qfdgpp7jpiai-nspr-4.19-dev/lib/pkgconfig:/nix/store/97dgpgfsa3l0mh3ajld9p8wgkwbqnyxp-bzip2-1.0.6.0.1-dev/lib/pkgconfig:/nix/store/sk1bmar9nq013b2kn898lizljjlc8asz-libarchive-3.3.2-dev/lib/pkgconfig:/nix/store/v19c13n4zng6nyb844z5gxgn2wmp416x-elfutils-0.173/lib/pkgconfig

[nix-shell:~/nonlibc]$ 
```
### xdpacket build not ok
```bash
# the `-I ~` stanza to force build of current nonlibc branch in my home dir
sirio@container:~/xdpacket$ nix-shell -I ~

# we don't see pkg-config dependency for nonlibc
[nix-shell:~/xdpacket]$ pkg-config --modversion nonlibc
Package nonlibc was not found in the pkg-config search path.
Perhaps you should add the directory containing `nonlibc.pc'
to the PKG_CONFIG_PATH environment variable
No package 'nonlibc' found

[nix-shell:~/xdpacket]$ echo $PKG_CONFIG_PATH 
/nix/store/8wfgl06xbcsxs6pmwr3n04kyhnvsh31d-python3-3.6.6/lib/pkgconfig:/nix/store/b46xsr24d671qymr5wbnyznka7y7v1wg-dpkg-1.19.0.5/lib/pkgconfig:/nix/store/p2vw003g0czpdpclbqsjjmcia11xci86-rpm-4.14.1-dev/lib/pkgconfig:/nix/store/n17a3q4npsvg7wvchf96ayg1a8dmk85y-popt-1.16/lib/pkgconfig:/nix/store/j20xyf0cbv81s5y1zc91wzwamkg7di0i-nss-3.38-dev/lib/pkgconfig:/nix/store/f28n054prjz3hrl4q773qfdgpp7jpiai-nspr-4.19-dev/lib/pkgconfig:/nix/store/97dgpgfsa3l0mh3ajld9p8wgkwbqnyxp-bzip2-1.0.6.0.1-dev/lib/pkgconfig:/nix/store/sk1bmar9nq013b2kn898lizljjlc8asz-libarchive-3.3.2-dev/lib/pkgconfig:/nix/store/v19c13n4zng6nyb844z5gxgn2wmp416x-elfutils-0.173/lib/pkgconfig

# but we DO see nonlibc has been included in this environment
[nix-shell:~/xdpacket]$ env | grep nonlibc | sed -nE 's/^([^=]+).*/\1/p'
HOST_PATH
buildInputs
nonlibc
CPATH
NIX_TARGET_CFLAGS_COMPILE
NIX_CFLAGS_COMPILE
_PATH
PATH

# liburcu however is NOT referenced at all
[nix-shell:~/xdpacket]$ env | grep rcu | sed -nE 's/^([^=]+).*/\1/p'

[nix-shell:~/xdpacket]$ pkg-config --modversion liburcu
Package liburcu was not found in the pkg-config search path.
Perhaps you should add the directory containing `liburcu.pc'
to the PKG_CONFIG_PATH environment variable
No package 'liburcu' found

[nix-shell:~/xdpacket]$ 
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44515

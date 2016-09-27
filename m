From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: idrisPackages.wl-pprint is broken
Date: Tue, 27 Sep 2016 19:04:02 +0000
Message-ID: <19014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19014
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Looks like this package hasn't been updated for more recent versions of Idris. I've made a PR that references this issue (see below).
```
code/nixpkgs > nix-build -A idrisPackages.wl-pprint -K                   
these derivations will be built:
  /nix/store/j5j5wp5k63v6v92rp1zwp1yl5vambqbn-wl-pprint.drv
building path(s) ‘/nix/store/abby2vchmm643ya3an3v96j7jjz2v4wr-wl-pprint’
'/tmp/nix-build-wl-pprint.drv-0/idris-libs/prelude' -> '/nix/store/jngs0kqpa2i4k22lyl5nh2s6cq1h5hyl-prelude/lib/idris-0.12.3/prelude'
'/tmp/nix-build-wl-pprint.drv-0/idris-libs/base' -> '/nix/store/9rs7p1gpmkyj7xp37b2jf5pqip9258zq-base/lib/idris-0.12.3/base'
unpacking sources
unpacking source archive /nix/store/w11p38ldr06al25a1h701qbhc1hgbng5-wl-pprint-120f654b0b9838b57e10b163d3562d959439fb07-src
source root is wl-pprint-120f654b0b9838b57e10b163d3562d959439fb07-src
patching sources
configuring
building
./Text/PrettyPrint/Leijen.idr:5:1:
'public' is deprecated. Use 'public export' instead.
./Text/PrettyPrint/Leijen.idr:43:10:
The 'abstract' keyword is deprecated. Use 'export' instead.
./Text/PrettyPrint/Leijen.idr:681:10:
The 'instance' keyword is deprecated. Use 'implementation' (or omit it) instead.
./Text/PrettyPrint/Leijen.idr:688:10:
The 'instance' keyword is deprecated. Use 'implementation' (or omit it) instead.
./Text/PrettyPrint/Leijen.idr:883:10:
The 'instance' keyword is deprecated. Use 'implementation' (or omit it) instead.
Type checking ./Text/PrettyPrint/Leijen.idr
./Text/PrettyPrint/Leijen.idr:101:1:
public export Text.PrettyPrint.Leijen.empty can't refer to private Text.PrettyPrint.Leijen.Empty
./Text/PrettyPrint/Leijen.idr:108:1:
public export Text.PrettyPrint.Leijen.line can't refer to private Text.PrettyPrint.Leijen.Line
./Text/PrettyPrint/Leijen.idr:114:1:
public export Text.PrettyPrint.Leijen.char can't refer to private Text.PrettyPrint.Leijen.Char'
./Text/PrettyPrint/Leijen.idr:122:1:
public export Text.PrettyPrint.Leijen.text can't refer to private Text.PrettyPrint.Leijen.Empty
./Text/PrettyPrint/Leijen.idr:130:1:
public export Text.PrettyPrint.Leijen.linebreak can't refer to private Text.PrettyPrint.Leijen.Line
./Text/PrettyPrint/Leijen.idr:134:1:
public export Text.PrettyPrint.Leijen.beside can't refer to private Text.PrettyPrint.Leijen.Cat
./Text/PrettyPrint/Leijen.idr:150:1:
public export Text.PrettyPrint.Leijen.nest can't refer to private Text.PrettyPrint.Leijen.Nest
./Text/PrettyPrint/Leijen.idr:153:1:
public export Text.PrettyPrint.Leijen.column can't refer to private Text.PrettyPrint.Leijen.Column
./Text/PrettyPrint/Leijen.idr:156:1:
public export Text.PrettyPrint.Leijen.nesting can't refer to private Text.PrettyPrint.Leijen.Nesting
./Text/PrettyPrint/Leijen.idr:164:1:
public export Text.PrettyPrint.Leijen.group can't refer to private Text.PrettyPrint.Leijen.Union
./Text/PrettyPrint/Leijen.idr:247:1:
public export Text.PrettyPrint.Leijen.indent can't refer to private Text.PrettyPrint.Leijen.spaces
./Text/PrettyPrint/Leijen.idr:641:1:
public export Text.PrettyPrint.Leijen.string can't refer to private Text.PrettyPrint.Leijen.string'
./Text/PrettyPrint/Leijen.idr:658:7:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:658:7:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:659:7:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:659:7:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:659:7:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:659:7:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:718:1:
public export Text.PrettyPrint.Leijen.fillBreak can't refer to private Text.PrettyPrint.Leijen.spaces
./Text/PrettyPrint/Leijen.idr:746:1:
public export Text.PrettyPrint.Leijen.fill can't refer to private Text.PrettyPrint.Leijen.spaces
./Text/PrettyPrint/Leijen.idr:774:14:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:774:14:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:775:14:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:775:14:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:779:8:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:779:8:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:780:9:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:780:9:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:780:9:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:780:9:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:786:13:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:786:13:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:787:13:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:787:13:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:787:13:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:787:13:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:796:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:796:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:797:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:797:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:797:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:797:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:798:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:798:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:798:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:800:12-17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:800:12-17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:800:12-17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:800:12-17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:801:18:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:801:18:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:801:18:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:801:18:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:802:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:802:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:802:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:802:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:803:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:803:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:803:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:803:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:804:16:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:804:16:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:804:16:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:804:16:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:805:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:805:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:805:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:805:17:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:806:18:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:806:18:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:806:18:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:806:18:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:809:19:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:809:19:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:809:19:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:809:19:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:810:20:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:810:20:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:810:20:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:810:20:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:798:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:798:11:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:775:14:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:775:14:Use of deprecated name Float
./Text/PrettyPrint/Leijen.idr:860:1:
public export Text.PrettyPrint.Leijen.displayS can't refer to private Text.PrettyPrint.Leijen.indentation
./Text/PrettyPrint/Leijen.idr:883:10:
Text.PrettyPrint.Leijen.Doc implementation of Prelude.Show.Show is possibly not total due to: Text.PrettyPrint.Leijen.renderPretty
note: keeping build directory ‘/tmp/nix-build-wl-pprint.drv-0’
builder for ‘/nix/store/j5j5wp5k63v6v92rp1zwp1yl5vambqbn-wl-pprint.drv’ failed with exit code 1
error: build of ‘/nix/store/j5j5wp5k63v6v92rp1zwp1yl5vambqbn-wl-pprint.drv’ failed
```
### Steps to reproduce
```
nix-build -A idrisPackages.wl-pprint
```
## Technical details
- System: 17.03.git.da514a2 (Gorilla)
- Nix version: (run `nix-env --version`)
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/19014

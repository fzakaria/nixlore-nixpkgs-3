From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qutebrowser: cannot open shared object file: Operation not permitted
Date: Mon, 23 Sep 2019 07:57:26 +0000
Message-ID: <69281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/69281
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[here](https://github.com/qutebrowser/qutebrowser/issues/4565) is the original issue from qutebrowser for reference. My comments are at the bottom explaining what I've done so far.

I am getting very close to adding support for the widevine plugin in qutebrowser. I would like to submit my work in a pr, but I have hit a final snag that I can't seem to figure out. For whatever reason, I cannot load `libwidevinecdm.so` when it is located in the nix store. When trying to play something back in qutebrowser I get the error:
```
[1:1:0923/013042.723958:ERROR:cdm_module.cc(136)] CDM at /nix/store/ghgv3wpc80y30s73wrqhq32hy6542ssx-widevine-cdm/lib/libwidevinecdm.so could not be loaded.
[1:1:0923/013042.724231:ERROR:cdm_module.cc(137)] Error: /nix/store/ghgv3wpc80y30s73wrqhq32hy6542ssx-widevine-cdm/lib/libwidevinecdm.so: cannot open shared object file: Operation not permitted
```

I know this is the nix store because if I simply copy the `libwidevinecdm.so` out of the nix store and into a writeable directory, even with the same permissions and owner, it loads and plays back content just fine.

**To Reproduce**
you will need the following package description:
```
{ stdenv, patchelf, gcc, glib, nspr, nss, ... }:
let
  inherit (stdenv) lib mkDerivation;
  mkrpath = p: "${lib.makeSearchPathOutput "lib" "lib64" p}:${lib.makeLibraryPath p}";
in
mkDerivation {
  name = "widevine-cdm";
  src = ./widevine;

  PATCH_RPATH = mkrpath [ gcc.cc glib nspr nss ];

  patchPhase = ''
    patchelf --set-rpath "$PATCH_RPATH" libwidevinecdm.so
  '';

  installPhase = ''
    install -vD libwidevinecdm.so \
      "$out/lib/libwidevinecdm.so"
  '';
}
```

I can't distribute widevine so if you just get a copy of `libwidevinecdm.so` yourself and put it in the src directory you should be able to build the package.

now put:
```
  c.qt.args.append('widevine-path=${widevine}/lib/libwidevinecdm.so')
```
 in your qutebrowser/config.py (replace ${widevine} with the full path). Finally load qutebrowser and head over to a [drm demo](https://bitmovin.com/demos/drm). You'll notice it won't play. If you want to see it work simply copy the `libwidevinecdm.so` from the derivation into a writable directory, point qutebrowser there and see the video playback no problems.

**Expected behavior**
Since it works in a writable directory, why shouldn't it work from a read-only one? Other libraries don't seem to have an issue loading from the nix store so something strange is happening here.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Sorry about all the convoluted steps to reproduce but I haven't automated the acquiring of libwidevine yet. Was gonna do it last when I hit this issue.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.2.11, NixOS, 19.09.git.64a45a4 (Loris)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(nrd): `""`
 - channels(root): `""`
 - nixpkgs: `/home/nrd/git/nixpkgs`



Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/69281

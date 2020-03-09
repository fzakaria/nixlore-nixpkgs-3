From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkg builds in nix-shell, but not in nix-env
Date: Mon, 09 Mar 2020 12:59:55 +0000
Message-ID: <82145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82145
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When I do "nix-shell $NIXPKGS -A surge" followed by "genericBuild", my pkg starts building. When I do "nix-env -f $NIXPKGS -iA surge" I get an error. What could cause that difference?

**To Reproduce**
```
cd $NIXPKGS
mkdir -p pkgs/applications/audio/surge/
echo '
{ stdenv, fetchgit, premake5, pkgconfig, cairo, libxkbcommon, libxcb, xcb-util-cursor, xcbutilkeysyms }:

stdenv.mkDerivation rec {
  pname = "surge";
  version = "1.6.6";

  src = fetchgit {
    url = "https://github.com/surge-synthesizer/surge";
    rev = "release_${version}";
    sha256 = "16mkapds0vbl83z6ch044gm0kbdvfqg9brbj3bd4a6yifl8kch7g";
    deepClone = true;
    };

  nativeBuildInputs = [ premake5 pkgconfig  ];

  buildInputs = [  cairo libxkbcommon libxcb xcb-util-cursor xcbutilkeysyms ];

  phases = [  "buildPhase" "installPhase" ];

  buildPhase = ''.
      cd surge
      patchShebangs build-linux.sh
      ./build-linux.sh build
    '';

  installPhase = ''
    mkdir -p $out/bin
    cp target/headless/Release/Surge/Surge-Headless $out/bin/
    mkdir -p $out/lib/lv2
    cp -r target/lv2/Release/Surge.lv2/ $out/lib/lv2
    mkdir -p $out/lib/vst
    cp target/vst3/Release/Surge.so $out/lib/vst
  '';

  meta = with stdenv.lib; {
    description = "Synthesizer plug-in (previously released as Vember Audio Surge)";
    homepage = https://surge-synthesizer.github.io;
    license = licenses.gpl3;
    platforms = platforms.linux;
    maintainers = with maintainers; [ magnetophon ];
  };

}
`  > pkgs/applications/audio/surge/default.nix
vim pkgs/top-level/all-packages.nix

```
insert ``  surge = callPackage ../applications/audio/surge { };`` before ``sunvox``
```
nix-env -f $NIXPKGS -iA surge
```

**Expected behavior**
I expect the pkg to install.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.107, NixOS, 20.09.git.3dd8cd60488 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.3`
 - channels(bart): `""`
 - channels(root): `"nixos-20.09pre215947.82b54d49066"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/82145

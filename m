From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: weird path issue with dockerTools.buildLayeredImage
Date: Tue, 28 Jan 2020 22:01:20 +0000
Message-ID: <78732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78732
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
It seems `dockerTools.buildLayeredImage` stopped working for one of my projects.

**To Reproduce**
default.nix
```nix
with import <nixpkgs> {};

let
  jasperstarter = import ./jasperstarter.nix;
in
pkgs.dockerTools.buildLayeredImage {
  name = "something";
  tag = "latest";
  created = "now";

  contents = [
    jasperstarter
    coreutils
  ];
  config.Cmd = [ "${bash}/bin/bash" ];
}
```
jasperstarter.nix
```nix
with import <nixpkgs> {};

stdenv.mkDerivation {
  name = "jasperstarter-3.5.0";
  src = fetchurl {
    url = mirror://sourceforge/project/jasperstarter/JasperStarter-3.5/jasperstarter-3.5.0-bin.tar.bz2;
    sha256 = "099ld05cq76yvpc5dy8fgvq3pd0i3fx0qla43vzfr8pj92774yjw";
  };

  buildInputs = [ makeWrapper ];

  installPhase = ''
    mkdir -p "$out/bin"
    cp -r lib $out/lib
    cp -r jdbc $out/jdbc
    makeWrapper ${jre8}/bin/java $out/bin/jasperstarter \
    --add-flags "-jar $out/lib/jasperstarter.jar"
  '';
}
```
```
$ docker run -it --rm something bin/jasperstarter
bin/jasperstarter: line 2: /nix/store/pg8ajhplix4sknbpvxscicbibfs8ml5i-openjdk-8u222-ga-jre/bin/java: No such file or directory
```
```
$ docker run -it --rm something ls -l /nix/store/pg8ajhplix4sknbpvxscicbibfs8ml5i-openjdk-8u222-ga-jre
total 4
lrwxrwxrwx 1 0 0 95 Jan  1  1970 bin -> /nix/store//nix/store/pg8ajhplix4sknbpvxscicbibfs8ml5i-openjdk-8u222-ga-jre/lib/openjdk/jre/bin
dr-xr-xr-x 1 0 0 14 Jan  1  1970 lib
dr-xr-xr-x 1 0 0 46 Jan  1  1970 nix-support
```
I think the `/nix/store//nix/store` part is bad.
```
$ docker run -it --rm something ls -l /nix/store/pg8ajhplix4sknbpvxscicbibfs8ml5i-openjdk-8u222-ga-jre/lib/openjdk/jre/bin
total 404
-r-xr-xr-x 1 0 0  20568 Jan  1  1970 clhsdb
-r-xr-xr-x 1 0 0  20568 Jan  1  1970 hsdb
-r-xr-xr-x 1 0 0  20448 Jan  1  1970 java
-r-xr-xr-x 1 0 0  20552 Jan  1  1970 jjs
-r-xr-xr-x 1 0 0  20552 Jan  1  1970 keytool
-r-xr-xr-x 1 0 0  20608 Jan  1  1970 orbd
-r-xr-xr-x 1 0 0  20552 Jan  1  1970 pack200
-r-xr-xr-x 1 0 0  20552 Jan  1  1970 policytool
-r-xr-xr-x 1 0 0  20552 Jan  1  1970 rmid
-r-xr-xr-x 1 0 0  20552 Jan  1  1970 rmiregistry
-r-xr-xr-x 1 0 0  20552 Jan  1  1970 servertool
-r-xr-xr-x 1 0 0  20608 Jan  1  1970 tnameserv
-r-xr-xr-x 1 0 0 121256 Jan  1  1970 unpack200
```
**Expected behavior**

**Screenshots**

**Additional context**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.97, NixOS, 20.03pre210233.d1ba7dae91d (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.2`
 - channels(root): `"nixos-20.03pre210639.e59dcf8ccec, nixos-hardware"`
 - channels(bbigras2): `"home-manager, nixos-19.09-19.09.1776.b926503738c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78732

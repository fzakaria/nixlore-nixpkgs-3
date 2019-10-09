From: "j0sh" <j0sh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: srt pkg-config include path incorrect
Date: Wed, 09 Oct 2019 17:34:18 +0000
Message-ID: <70872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70872
X-GitHub-Login: j0sh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After installing the srt module, the include path as shown by pkg-config is incorrect. The path is prefixed twice., eg `/path/to/srt//path/to/srt/include`

**To Reproduce**
Steps to reproduce the behavior:

1. Make this nix-shell derivation:
```
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "env";
  env = buildEnv { name = "env"; paths = buildInputs;  };
  buildInputs = [
    pkg-config
    srt
  ];
}
```
2. Run `pkg-config --cflags srt`
```
$ pkg-config --cflags srt
-I/nix/store/a2yngvr7i16pik628clnkzhvc77x5mx7-srt-1.3.2//nix/store/a2yngvr7i16pik628clnkzhvc77x5mx7-srt-1.3.2/include -I/nix/store/a2yngvr7i16pik628clnkzhvc77x5mx7-srt-1.3.2//nix/store/a2yngvr7i16pik628clnkzhvc77x5mx7-srt-1.3.2/include/srt
```
Note that the prefix is included twice.

Inspecting the .pc file confirms this:
```
$ cat /nix/store/a2yngvr7i16pik628clnkzhvc77x5mx7-srt-1.3.2/lib/pkgconfig/srt.pc 
prefix=/nix/store/a2yngvr7i16pik628clnkzhvc77x5mx7-srt-1.3.2
exec_prefix=${prefix}
libdir=${exec_prefix}/lib
includedir=${prefix}//nix/store/a2yngvr7i16pik628clnkzhvc77x5mx7-srt-1.3.2/include
```
**Expected behavior**

The include path should be correct. In particular, the `includedir` shouldn't be doubled up.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
Add any other context about the problem here.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
$ nix run nixpkgs.nix-info -c nix-info -m
[2 copied (0.0 MiB), 0.0 MiB DL]
 - system: `"x86_64-darwin"`
 - host os: `Darwin 18.7.0, macOS 10.14.6`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2.2`
 - channels(josh): `"nixpkgs-19.09pre186574.88d9f776091"`
 - nixpkgs: `/Users/josh/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: srt
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70872

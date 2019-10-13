From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: CMake can't find gdkconfig.h and glibconfig.h
Date: Sun, 13 Oct 2019 19:46:57 +0000
Message-ID: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
If you try to build any software that uses CMake and GTK2 you'll notice that CMake can't find all the required components. In particular it'll complain about GTK2_GDKCONFIG_INCLUDE_DIR and GTK2_GLIBCONFIG_INCLUDE_DIR not found. This bug is presently circumvented in Nixpkgs by using Nix expressions to substitute actual paths to CMake before configuring phase so it won't need to search for them.

While this works for Nixpkgs it makes it extremely difficult for newbies to compile such software from sources. Using just nix-shell won't suffice anymore. I believe that fixing CMake FindGTK2 module would make more sense.

**To Reproduce**
Steps to reproduce the behavior:
1. Create a test `CMakeLists.txt` with just one line: `find_package(GTK2)`
2. Run `nix-shell -p cmake pkgconfig gtk2`
3. Run `cmake .`

**Expected behavior**
It should succeed without complaining about files not found.

**Metadata**
```
 - system: `"i686-linux"`
 - host os: `Linux 5.2.17, NixOS, 19.03.173553.6420e2649fa (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173553.6420e2649fa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71091

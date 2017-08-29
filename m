From: "Hoang Xuan Phu" <phuhimself@phunehehe.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python.withPackages: ignore collisions
Date: Tue, 29 Aug 2017 02:07:45 +0000
Message-ID: <28666.patch.449bdf0813c8@nixpkgs.nixlore.dev>
In-Reply-To: <28666@nixpkgs.nixlore.dev>
References: <28666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28666/commits/449bdf0813c890306d6c4ceb5b21969b1faac6f4
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some Python packages have paths that will otherwise collide. As an
example:

```
nix-build --no-out-link --expr '(import ./. {}).python.withPackages (ps: with ps; [pylint pytest])'
these derivations will be built:
  /nix/store/p45ffzp7h06vsp76lss76mvrz0xc10z2-python-2.7.13-env.drv
building path(s) ‘/nix/store/j1dvlk4207vi7szx41jjipbafyxyi6h7-python-2.7.13-env’
collision between `/nix/store/r8vhvakvxac14rggwfxddyqhhpwsn5pf-python2.7-logilab-common-0.63.2/bin/.pytest-wrapped' and `/nix/store/8mv8wrrmnads4lqmh0nic1xfdgwdvdxx-python2.7-pytest-3.0.7/bin/.pytest-wrapped'
builder for ‘/nix/store/p45ffzp7h06vsp76lss76mvrz0xc10z2-python-2.7.13-env.drv’ failed with exit code 25
error: build of ‘/nix/store/p45ffzp7h06vsp76lss76mvrz0xc10z2-python-2.7.13-env.drv’ failed
```
---
 pkgs/development/interpreters/python/with-packages.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/interpreters/python/with-packages.nix b/pkgs/development/interpreters/python/with-packages.nix
index e1de0b2ee4ca..5083b8abffc9 100644
--- a/pkgs/development/interpreters/python/with-packages.nix
+++ b/pkgs/development/interpreters/python/with-packages.nix
@@ -1,3 +1,6 @@
 { buildEnv, pythonPackages }:
 
-f: let packages = f pythonPackages; in buildEnv.override { extraLibs = packages; }
+f: let packages = f pythonPackages; in buildEnv.override {
+  extraLibs = packages;
+  ignoreCollisions = true;
+}

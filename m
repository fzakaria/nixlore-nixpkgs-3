From: "Ivan Kozik" <ivan@ludios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] pythonPackages.lupa: init at 1.7
Date: Tue, 25 Dec 2018 07:05:22 +0000
Message-ID: <52814.patch.9d17e0e08e2c@nixpkgs.nixlore.dev>
In-Reply-To: <52814@nixpkgs.nixlore.dev>
References: <52814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52814/commits/9d17e0e08e2c8ee793812a5da04aebdbc80745d8
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use lua instead of luajit because of problems on Darwin:

  File "/private/var/folders/ym/xnfgyq_n2fzgzzx9gtccxdjm0000gn/T/nix-build-python3.7-lupa-1.7.drv-0/lupa-1.7/lupa/tests/test.py", line 29, in setUp
    self.lua = lupa.LuaRuntime(**self.lua_runtime_kwargs)
  File "lupa/_lupa.pyx", line 208, in lupa._lupa.LuaRuntime.__cinit__
    raise LuaError("Failed to initialise Lua runtime")
lupa._lupa.LuaError: Failed to initialise Lua runtime
---
 .../python-modules/lupa/default.nix           | 25 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/development/python-modules/lupa/default.nix

diff --git a/pkgs/development/python-modules/lupa/default.nix b/pkgs/development/python-modules/lupa/default.nix
new file mode 100644
index 000000000000..999f338c929c
--- /dev/null
+++ b/pkgs/development/python-modules/lupa/default.nix
@@ -0,0 +1,25 @@
+{ lib
+, buildPythonPackage
+, fetchPypi
+, lua
+, pkgconfig
+}:
+
+buildPythonPackage rec {
+  pname = "lupa";
+  version = "1.7";
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "0xvfh27rv7ili9xc5nfg2nnnlj9iyxxcjinkcs71xz1spxp3zmyj";
+  };
+
+  buildInputs = [ lua pkgconfig ];
+
+  meta = with lib; {
+    description = "Integrates the runtime of Lua or LuaJIT2 into CPython";
+    homepage = https://github.com/scoder/lupa;
+    license = licenses.mit;
+    maintainers = with maintainers; [ ivan ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d148d85f6fc7..eeb5886a634a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1999,6 +1999,8 @@ in {
 
   luftdaten = callPackage ../development/python-modules/luftdaten { };
 
+  lupa = callPackage ../development/python-modules/lupa { };
+
   m2r = callPackage ../development/python-modules/m2r { };
 
   mailchimp = callPackage ../development/python-modules/mailchimp { };

From: "Austin Seipp" <aseipp@pobox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.httptools: init at 0.0.11
Date: Tue, 01 Jan 2019 14:33:18 +0000
Message-ID: <53144.patch.ff0f03bfa447@nixpkgs.nixlore.dev>
In-Reply-To: <53144@nixpkgs.nixlore.dev>
References: <53144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53144/commits/ff0f03bfa44780bc90792002b334c1e00c46bcbb
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Austin Seipp <aseipp@pobox.com>
---
 .../python-modules/httptools/default.nix      | 21 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 ++
 2 files changed, 23 insertions(+)
 create mode 100644 pkgs/development/python-modules/httptools/default.nix

diff --git a/pkgs/development/python-modules/httptools/default.nix b/pkgs/development/python-modules/httptools/default.nix
new file mode 100644
index 000000000000..25bc30252a8b
--- /dev/null
+++ b/pkgs/development/python-modules/httptools/default.nix
@@ -0,0 +1,21 @@
+{ stdenv, buildPythonPackage, fetchPypi, isPy3k
+}:
+
+buildPythonPackage rec {
+  pname   = "httptools";
+  version = "0.0.11";
+
+  disabled = !isPy3k;
+
+  src = fetchPypi {
+    inherit pname version;
+    sha256 = "1idps97v4ssk9v10vdza942w5ixqa9rm84cqn0lcms7hpqxp1iq4";
+  };
+
+  meta = with stdenv.lib; {
+    description = "Fast HTTP Parser";
+    homepage    = https://github.com/MagicStack/httptools;
+    license     = licenses.mit;
+    maintainers = with maintainers; [ thoughtpolice ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index df8ed8491694..0dbbe69561b8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5141,6 +5141,8 @@ in {
 
   uvloop = callPackage ../development/python-modules/uvloop { };
 
+  httptools = callPackage ../development/python-modules/httptools { };
+
 });
 
 in fix' (extends overrides packages)

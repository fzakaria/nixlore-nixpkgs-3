From: "Robret Soeldner" <r.soeldner@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] argtable: init at 2.13
Date: Fri, 28 Dec 2018 12:52:34 +0000
Message-ID: <53007.patch.1c960510a503@nixpkgs.nixlore.dev>
In-Reply-To: <53007@nixpkgs.nixlore.dev>
References: <53007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53007/commits/1c960510a50364e5877e4c77c86be8e8df44dc52
X-GitHub-Login: rsoeldner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/argtable2/default.nix | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)
 create mode 100644 pkgs/tools/misc/argtable2/default.nix

diff --git a/pkgs/tools/misc/argtable2/default.nix b/pkgs/tools/misc/argtable2/default.nix
new file mode 100644
index 000000000000..2a08b7c2861a
--- /dev/null
+++ b/pkgs/tools/misc/argtable2/default.nix
@@ -0,0 +1,21 @@
+{ stdenv
+, fetchurl
+}:
+
+stdenv.mkDerivation rec {
+  name = "argtable-${version}";
+  version = "2.13";
+
+  src = fetchurl {
+    url = http://prdownloads.sourceforge.net/argtable/argtable2-13.tar.gz;
+    sha256 = "1gyxf4bh9jp5gb3l6g5qy90zzcf3vcpk0irgwbv1lc6mrskyhxwg";
+  };
+
+  meta = with stdenv.lib; {
+    homepage = https://www.argtable.org/;
+    description = "A Cross-Platform, Single-File, ANSI C Command-Line Parsing Library";
+    license = licenses.bsd3;
+    maintainers = with maintainers; [ rsoeldner ];
+  };
+}
+

From: "adisbladis" <adisbladis@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] raft: init at 0.9.5
Date: Mon, 02 Sep 2019 16:26:33 +0000
Message-ID: <67955.patch.ecbcdab11a15@nixpkgs.nixlore.dev>
In-Reply-To: <67955@nixpkgs.nixlore.dev>
References: <67955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67955/commits/ecbcdab11a15bae674efae5460405271f52ad486
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/raft/default.nix | 33 +++++++++++++++++++++
 pkgs/top-level/all-packages.nix             |  1 +
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/development/libraries/raft/default.nix

diff --git a/pkgs/development/libraries/raft/default.nix b/pkgs/development/libraries/raft/default.nix
new file mode 100644
index 000000000000..b7b8a296ac37
--- /dev/null
+++ b/pkgs/development/libraries/raft/default.nix
@@ -0,0 +1,33 @@
+{ stdenv
+, fetchFromGitHub
+, autoreconfHook
+, pkgconfig
+, libuv
+}:
+
+let
+  pname = "raft";
+  version = "0.9.5";
+
+in stdenv.mkDerivation {
+  inherit pname version;
+
+  src = fetchFromGitHub {
+    owner = "CanonicalLtd";
+    repo = pname;
+    rev = "v${version}";
+    sha256 = "1q49f5mmv6nr6dxhnp044xwc6jlczgh0nj0bl6718wiqh28411x0";
+  };
+
+  nativeBuildInputs = [ autoreconfHook pkgconfig ];
+
+  buildInputs = [ libuv ];
+
+  meta = with stdenv.lib; {
+    description = "C implementation of the Raft consensus protocol";
+    homepage = "https://github.com/CanonicalLtd/raft";
+    license = licenses.asl20;
+    maintainers = with maintainers; [ ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0a4968bca739..14f05bcbdc6f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13702,6 +13702,7 @@ in
   });
   libco = callPackage ../development/libraries/libco { };
 
+  raft = callPackage ../development/libraries/raft { };
 
   dqlite = callPackage ../development/libraries/dqlite { };
 

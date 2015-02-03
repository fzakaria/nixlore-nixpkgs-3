From: "Ben Ford" <ben@perurbis.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Add the rdkafka c library
Date: Tue, 03 Feb 2015 18:44:20 +0000
Message-ID: <6123.patch.12f9ea9773e7@nixpkgs.nixlore.dev>
In-Reply-To: <6123@nixpkgs.nixlore.dev>
References: <6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6123/commits/12f9ea9773e78ee9c247696ad839a8d33b74054d
X-GitHub-Login: commandodev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/rdkafka/default.nix | 25 +++++++++++++++++++
 1 file changed, 25 insertions(+)
 create mode 100644 pkgs/development/libraries/rdkafka/default.nix

diff --git a/pkgs/development/libraries/rdkafka/default.nix b/pkgs/development/libraries/rdkafka/default.nix
new file mode 100644
index 000000000000..cd7cc2e55057
--- /dev/null
+++ b/pkgs/development/libraries/rdkafka/default.nix
@@ -0,0 +1,25 @@
+{ stdenv, fetchgit, pkgs }:
+
+stdenv.mkDerivation rec {
+  version = "0.8.5";
+  name = "rdkafka";
+
+  # Maintenance repo for libtar (Arch Linux uses this)
+  src = fetchgit {
+    url = "https://github.com/edenhill/librdkafka.git";
+    rev = "refs/tags/${version}";
+    sha256 = "05a83hmpz1xmnln0wa7n11ijn08zxijdvpdswyymxbdlg69w31y1";
+  };
+
+  patchPhase = "patchShebangs .";
+  
+  buildInputs = [ pkgs.zlib pkgs.perl ];
+
+  meta = with stdenv.lib; {
+    description = "librdkafka - Apache Kafka C/C++ client library";
+    homepage = "https://github.com/edenhill/librdkafka";
+    license = licenses.bsd2;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.boothead ];
+  };
+}

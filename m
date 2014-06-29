From: "Emery Hemingway" <emery@vfemail.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bitmonero: intial expression
Date: Sun, 29 Jun 2014 16:25:23 +0000
Message-ID: <3130.patch.925e8f294823@nixpkgs.nixlore.dev>
In-Reply-To: <3130@nixpkgs.nixlore.dev>
References: <3130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3130/commits/925e8f294823bf03f4a9a110f9bf32fecc5af84f
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bitmonero/default.nix | 27 ++++++++++++++++++++
 pkgs/top-level/all-packages.nix              |  2 ++
 2 files changed, 29 insertions(+)
 create mode 100644 pkgs/applications/misc/bitmonero/default.nix

diff --git a/pkgs/applications/misc/bitmonero/default.nix b/pkgs/applications/misc/bitmonero/default.nix
new file mode 100644
index 000000000000..28de726713d4
--- /dev/null
+++ b/pkgs/applications/misc/bitmonero/default.nix
@@ -0,0 +1,27 @@
+{ stdenv, fetchgit, cmake, boost }:
+
+let
+  rev = "ec8b5663086ecf81e54965418b80321429f1a53b";
+  date = "20140528";
+in
+stdenv.mkDerivation {
+  name = "bitmonero-${date}-${stdenv.lib.strings.substring 0 7 rev}";
+
+  src = fetchgit {
+    url = https://github.com/bitmonero-project/bitmonero.git;
+    inherit rev;
+    sha256 = "242c1d28acca8ffa03255dbfc9eb9665bdbae4ab12639af935f9d787a880ba91";
+  };
+
+  buildInputs = [ cmake boost ];
+
+  installPhase = ''
+    mkdir -p $out/bin
+    cp src/bitmonerod src/connectivity_tool src/simpleminer src/simplewallet $out/bin
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = http://monero.cc/;
+    maintainers = [ maintainers.emery ];
+  };
+}
\ No newline at end of file
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3354569488b9..f4aec106b01b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8078,6 +8078,8 @@ let
 
   bitcoin = callPackage ../applications/misc/bitcoin { };
 
+  bitmonero = callPackage ../applications/misc/bitmonero { };
+
   bitlbee = callPackage ../applications/networking/instant-messengers/bitlbee {
     gnutls = gnutls;
     libotr = libotr_3_2;

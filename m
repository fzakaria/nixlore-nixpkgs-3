From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bitcoin(d): add git master version
Date: Mon, 02 Feb 2015 19:46:00 +0000
Message-ID: <6108.patch.7e347a875a91@nixpkgs.nixlore.dev>
In-Reply-To: <6108@nixpkgs.nixlore.dev>
References: <6108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6108/commits/7e347a875a9134de1b1773c98ed7d9162cd8fcd4
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/bitcoin/master.nix | 48 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  4 +-
 2 files changed, 50 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/misc/bitcoin/master.nix

diff --git a/pkgs/applications/misc/bitcoin/master.nix b/pkgs/applications/misc/bitcoin/master.nix
new file mode 100644
index 000000000000..d7cf6dc44196
--- /dev/null
+++ b/pkgs/applications/misc/bitcoin/master.nix
@@ -0,0 +1,48 @@
+{ fetchFromGitHub, stdenv, openssl, autoreconfHook, db48, boost, zlib, miniupnpc, qt4
+, utillinux, pkgconfig, protobuf, qrencode, gui ? true }:
+
+with stdenv.lib;
+
+stdenv.mkDerivation rec {
+  version = "0.9.4";
+  name = "bitcoin${toString (optional (!gui) "d")}-${version}";
+
+  src = fetchFromGitHub {
+    owner = "bitcoin";
+    repo = "bitcoin";
+    rev = "v${version}";
+    sha256 = "071y6wz4slhpwm7vnp3ski6x8900f6nssh00zcj3f4vp0968n76m";
+  };
+
+  # hexdump from utillinux is required for tests
+  buildInputs = [
+    openssl db48 boost zlib miniupnpc utillinux pkgconfig protobuf autoreconfHook
+  ] ++ optionals gui [ qt4 qrencode ];
+
+  preCheck = ''
+    # At least one test requires writing in $HOME
+    HOME=$TMPDIR
+  '';
+
+  configureFlags = [ "--with-boost-libdir=${boost.lib}/lib" ];
+
+  doCheck = true;
+
+  enableParallelBuilding = true;
+
+  passthru.walletName = "bitcoin";
+
+  meta = {
+      description = "Peer-to-peer electronic cash system";
+      longDescription= ''
+        Bitcoin is a free open source peer-to-peer electronic cash system that is
+        completely decentralized, without the need for a central server or trusted
+        parties.  Users hold the crypto keys to their own money and transact directly
+        with each other, with the help of a P2P network to check for double-spending.
+      '';
+      homepage = "http://www.bitcoin.org/";
+      maintainers = [ maintainers.roconnor ];
+      license = licenses.mit;
+      platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 04a592a7e566..4f4e6b1fc038 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9527,8 +9527,8 @@ let
 
   bibletime = callPackage ../applications/misc/bibletime { };
 
-  bitcoin = callPackage ../applications/misc/bitcoin {};
-  bitcoind = callPackage ../applications/misc/bitcoin { gui = false; };
+  bitcoin = callPackage ../applications/misc/bitcoin/master.nix {};
+  bitcoind = callPackage ../applications/misc/bitcoin/master.nix { gui = false; };
 
   altcoins = recurseIntoAttrs (
     (callPackage ../applications/misc/bitcoin/altcoins.nix {}) //

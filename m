From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.socket: accept Darwin broadcast connection errno
Date: Sun, 20 Dec 2026 07:59:23 +0000
Message-ID: <604972.patch.703a2ac89a7b@nixpkgs.nixlore.dev>
In-Reply-To: <604972@nixpkgs.nixlore.dev>
References: <604972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604972/commits/703a2ac89a7b5dcea0142a7d0601e81835daabf1
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-darwin.nix           |  4 ++++
 .../patches/socket-darwin-broadcast-connect.patch      | 10 ++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/socket-darwin-broadcast-connect.patch

diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index 44a0baff0e67..a92212a155ed 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -24,6 +24,10 @@ self: super:
 
     double-conversion = addExtraLibrary pkgs.libcxx super.double-conversion;
 
+    # Darwin rejects TCP connections to INADDR_NONE (the broadcast address)
+    # with EAFNOSUPPORT. Keep the failed-connect assertion and both suites.
+    socket = appendPatch ./patches/socket-darwin-broadcast-connect.patch super.socket;
+
     # darwin doesn't have sub-second resolution
     # https://github.com/hspec/mockery/issues/11
     mockery = overrideCabal (drv: {
diff --git a/pkgs/development/haskell-modules/patches/socket-darwin-broadcast-connect.patch b/pkgs/development/haskell-modules/patches/socket-darwin-broadcast-connect.patch
new file mode 100644
index 000000000000..e11e05d5b7d7
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/socket-darwin-broadcast-connect.patch
@@ -0,0 +1,10 @@
+--- a/test/test.hs
++++ b/test/test.hs
+@@ -99,6 +99,7 @@
+               case r of
+                 Left e   | e == eNetworkUnreachable  -> return ()
+                          | e == eAddressNotAvailable -> return ()
++                         | e == eAddressFamilyNotSupported -> return ()
+                          | otherwise                 -> throwIO e
+                 Right () -> assertFailure "connection should have failed"
+           )

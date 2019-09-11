From: "Averell Dalton" <averell+nixpkgs@rxd4.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.dbus: multiple addresses patch
Date: Wed, 11 Sep 2019 23:48:13 +0000
Message-ID: <68529.patch.606966a749c3@nixpkgs.nixlore.dev>
In-Reply-To: <68529@nixpkgs.nixlore.dev>
References: <68529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68529/commits/606966a749c320ef3056ad8347140a2b6af94669
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |  3 +++
 .../patches/dbus-session-multiple.patch       | 21 +++++++++++++++++++
 2 files changed, 24 insertions(+)
 create mode 100644 pkgs/development/haskell-modules/patches/dbus-session-multiple.patch

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index c4cca42309db..f5a88f645465 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -86,6 +86,9 @@ self: super: {
     doCheck = !pkgs.stdenv.isDarwin;
   });
 
+  # See #68498 and rblaze/haskell-dbus#37
+  dbus = appendPatch super.dbus ./patches/dbus-session-multiple.patch;
+
   # https://github.com/froozen/kademlia/issues/2
   kademlia = dontCheck super.kademlia;
 
diff --git a/pkgs/development/haskell-modules/patches/dbus-session-multiple.patch b/pkgs/development/haskell-modules/patches/dbus-session-multiple.patch
new file mode 100644
index 000000000000..543cdac2a2f3
--- /dev/null
+++ b/pkgs/development/haskell-modules/patches/dbus-session-multiple.patch
@@ -0,0 +1,21 @@
+diff --git a/lib/DBus/Internal/Address.hs b/lib/DBus/Internal/Address.hs
+index 7365110..c01fad3 100644
+--- a/lib/DBus/Internal/Address.hs
++++ b/lib/DBus/Internal/Address.hs
+@@ -19,6 +19,7 @@ import           Data.Char (digitToInt, ord, chr)
+ import           Data.List (intercalate)
+ import qualified Data.Map
+ import           Data.Map (Map)
++import           Data.Maybe (listToMaybe)
+ import qualified System.Environment
+ import           Text.Printf (printf)
+ 
+@@ -151,7 +152,7 @@ getSystemAddress = do
+ getSessionAddress :: IO (Maybe Address)
+ getSessionAddress = do
+     env <- getenv "DBUS_SESSION_BUS_ADDRESS"
+-    return (env >>= parseAddress)
++    return $ maybe Nothing listToMaybe (env >>= parseAddresses)
+ 
+ -- | Returns the address in the environment variable
+ -- @DBUS_STARTER_ADDRESS@, which must be set.

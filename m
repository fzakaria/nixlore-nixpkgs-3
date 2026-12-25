From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.pubnubsub-handler: drop
Date: Fri, 25 Dec 2026 01:11:21 +0000
Message-ID: <607097.patch.c89a8a9611cd@nixpkgs.nixlore.dev>
In-Reply-To: <607097@nixpkgs.nixlore.dev>
References: <607097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607097/commits/c89a8a9611cdf97eb293b2bff122b419902430af
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../pubnubsub-handler/default.nix             | 36 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 --
 3 files changed, 1 insertion(+), 38 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pubnubsub-handler/default.nix

diff --git a/pkgs/development/python-modules/pubnubsub-handler/default.nix b/pkgs/development/python-modules/pubnubsub-handler/default.nix
deleted file mode 100644
index 520acc0a1a76..000000000000
--- a/pkgs/development/python-modules/pubnubsub-handler/default.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchPypi,
-  pubnub,
-  pycryptodomex,
-  requests,
-}:
-
-buildPythonPackage rec {
-  pname = "pubnubsub-handler";
-  version = "1.0.9";
-  format = "setuptools";
-
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256:1c44x19zi709sazgl060nkqa7vbaf3iyhwcnwdykhsbipvp6bscy";
-  };
-
-  propagatedBuildInputs = [
-    pubnub
-    pycryptodomex
-    requests
-  ];
-
-  # Project has no tests
-  doCheck = false;
-  pythonImportsCheck = [ "pubnubsubhandler" ];
-
-  meta = {
-    description = "PubNub subscription between PubNub and Home Assistant";
-    homepage = "https://github.com/w1ll1am23/pubnubsub-handler";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ fab ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 8a772d609ca3..58d9148f109c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -626,6 +626,7 @@ mapAliases {
   proxy_tools = throw "'proxy_tools' has been renamed to/replaced by 'proxy-tools'"; # Converted to throw 2025-10-29
   ptable = throw "ptable has been removed, as it is unmaintained and broken"; # added 2025-05-25
   publicsuffix = throw "'publicsuffix' is unmaintained since 2019. The API compatible publicsuffix2 should be used instead."; # Added 2025-12-19
+  pubnubsub-handler = throw "'pubnubsub-handler' was removed because Home Assistant no longer uses it"; # added 2026-12-24
   push-receiver = throw "push-receiver has been removed since it is unmaintained for 3 years"; # added 2025-05-17
   pushbullet = throw "'pushbullet' has been renamed to/replaced by 'pushbullet-py'"; # Converted to throw 2025-10-29
   Pweave = throw "'Pweave' has been renamed to/replaced by 'pweave'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9bc0923d84f1..4931b035b7fe 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -14478,8 +14478,6 @@ self: super: with self; {
 
   pubnub = callPackage ../development/python-modules/pubnub { };
 
-  pubnubsub-handler = callPackage ../development/python-modules/pubnubsub-handler { };
-
   pudb = callPackage ../development/python-modules/pudb { };
 
   pueblo = callPackage ../development/python-modules/pueblo { };

From: "Grimmauld" <Grimmauld@grimmauld.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.asyncssh: nettle -> nettle_4
Date: Sat, 12 Dec 2026 15:19:39 +0000
Message-ID: <601400.patch.6822bd82e7e6@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/6822bd82e7e63b27bbcbbad8b99472102e3fe9bc
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151939.ookze7i_5EjoWj03NeQVtfh5ALzCtd2RPQKpMsJNYm8@z>

Upstream only looks for the so-name [1], which we can satisfy.

[1] https://github.com/ronf/asyncssh/blob/7bd1bcb5d876f8f5a5635f34f3e57fd48329b10b/asyncssh/crypto/umac.py#L142
---
 pkgs/development/python-modules/asyncssh/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/asyncssh/default.nix b/pkgs/development/python-modules/asyncssh/default.nix
index b2f52026e404..5b3652ce2ae4 100644
--- a/pkgs/development/python-modules/asyncssh/default.nix
+++ b/pkgs/development/python-modules/asyncssh/default.nix
@@ -9,7 +9,7 @@
   ifaddr,
   libnacl,
   libsodium,
-  nettle,
+  nettle_4,
   openssh,
   openssl,
   pyopenssl,
@@ -34,7 +34,7 @@ buildPythonPackage rec {
 
   dependencies = [
     cryptography
-    nettle
+    nettle_4
     typing-extensions
   ];
 

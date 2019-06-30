From: "Benjamin Esham" <benjamin@esham.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] mtxclient: mark package as broken on Darwin
Date: Sun, 30 Jun 2019 17:19:43 +0000
Message-ID: <63958.patch.39aac077235f@nixpkgs.nixlore.dev>
In-Reply-To: <63958@nixpkgs.nixlore.dev>
References: <63958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63958/commits/39aac077235f2000d4ccc4effcd8140a9901795e
X-GitHub-Login: bdesham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

All of the dependencies of this package are now available on Darwin, but
the package itself still fails to build on that platform.
---
 pkgs/development/libraries/mtxclient/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/libraries/mtxclient/default.nix b/pkgs/development/libraries/mtxclient/default.nix
index ee8c8f101a24..ef8525cf54d7 100644
--- a/pkgs/development/libraries/mtxclient/default.nix
+++ b/pkgs/development/libraries/mtxclient/default.nix
@@ -27,5 +27,9 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
     maintainers = with maintainers; [ fpletz ];
     platforms = platforms.unix;
+
+    # As of 2019-06-30, all of the dependencies are available on macOS but the
+    # package itself does not build.
+    broken = stdenv.isDarwin;
   };
 }

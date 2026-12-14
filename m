From: "Sergei Zimmerman" <sergei@zimmerman.foo>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/49] boost193: fix musl build
Date: Mon, 14 Dec 2026 21:11:14 +0000
Message-ID: <602490.patch.9654f0e249ff@nixpkgs.nixlore.dev>
In-Reply-To: <602490@nixpkgs.nixlore.dev>
References: <602490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602490/commits/9654f0e249ffb24272300c25e1d54edad179bd82
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214211114.VAXLhPscQeImCCmg6M3QcbHmOJy-b4yIiZAXZPaXTcE@z>

With musl, NULL is defined to nullptr, which has the nullptr_t type, so the usually
non-fatal warning fails the build.
---
 pkgs/development/libraries/boost/generic.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/boost/generic.nix b/pkgs/development/libraries/boost/generic.nix
index 2ac140882b3b..62d74b3c5665 100644
--- a/pkgs/development/libraries/boost/generic.nix
+++ b/pkgs/development/libraries/boost/generic.nix
@@ -180,7 +180,12 @@ stdenv.mkDerivation {
         sha256 = "sha256-O1dH8H1kPZvj4ol47TvlW7+MIejy7uggcIOnZ2t8/UI=";
       })
     ]
-
+    # Fix musl builds.
+    ++ lib.optional (version == "1.93.0") (fetchpatch {
+      url = "https://github.com/boostorg/serialization/commit/3e4f164ed226215bf2772a4f04a621a516d7978c.patch";
+      relative = "include";
+      hash = "sha256-p9Zn8If+ZmWqS1FyaRSv8NaclRZtcq3f9QWAYbWuqww=";
+    })
     ++ lib.optional (lib.versionAtLeast version "1.88") ./cmake-paths-188.patch
     # Fixes ABI detection
     ++ lib.optional (version == "1.83.0") (fetchpatch {

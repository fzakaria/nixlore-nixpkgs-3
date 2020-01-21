From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nudoku: fix for gettext 0.20
Date: Tue, 21 Jan 2020 17:09:18 +0000
Message-ID: <78190.patch.7187eae18926@nixpkgs.nixlore.dev>
In-Reply-To: <78190@nixpkgs.nixlore.dev>
References: <78190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78190/commits/7187eae18926f2ba0be33cab2e17b30d7c3082d1
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nudoku/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
index b76e967ebb63..b9e521bce369 100644
--- a/pkgs/games/nudoku/default.nix
+++ b/pkgs/games/nudoku/default.nix
@@ -11,6 +11,11 @@ stdenv.mkDerivation rec {
     sha256 = "0rj8ajni7gssj0qbf1jn51699sadxwsr6ca2718w74psv7acda8h";
   };
 
+  # Allow gettext 0.20
+  postPatch = ''
+    substituteInPlace configure.ac --replace 0.19 0.20
+  '';
+
   nativeBuildInputs = [ autoreconfHook pkgconfig gettext ];
   buildInputs = [ ncurses ];
 

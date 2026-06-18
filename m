From: "Andrea Coradi" <andrea@coradi.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] cutter: fix file picker crash with GTK
Date: Thu, 18 Jun 2026 08:10:55 +0000
Message-ID: <532917.patch.e497c6955d22@nixpkgs.nixlore.dev>
In-Reply-To: <532917@nixpkgs.nixlore.dev>
References: <532917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/532917/commits/e497c6955d22918739b69c0497b0ab6cffb6156c
X-GitHub-Login: andreacoradi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260618081055._zSWrrxOO99GPlhRQuNgr2g_UPgH6HMdmcx017Cqt_A@z>

---
 pkgs/by-name/cu/cutter/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/cu/cutter/package.nix b/pkgs/by-name/cu/cutter/package.nix
index 3da5d1f86b02..3f23fba563b4 100644
--- a/pkgs/by-name/cu/cutter/package.nix
+++ b/pkgs/by-name/cu/cutter/package.nix
@@ -8,6 +8,7 @@
   # nativeBuildInputs
   cmake,
   pkg-config,
+  wrapGAppsHook3,
   # Qt
   qt6,
   # buildInputs
@@ -42,6 +43,9 @@ let
       pkg-config
       python3
       qt6.wrapQtAppsHook
+    ]
+    ++ lib.optionals stdenv.hostPlatform.isLinux [
+      wrapGAppsHook3
     ];
 
     propagatedBuildInputs = [

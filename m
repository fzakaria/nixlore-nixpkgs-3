From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libv4l: disable building qt
Date: Tue, 20 Aug 2019 22:23:20 +0000
Message-ID: <67132.patch.daba891d2471@nixpkgs.nixlore.dev>
In-Reply-To: <67132@nixpkgs.nixlore.dev>
References: <67132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67132/commits/daba891d2471c30bb2d24fd27b3f77acd31787cc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fda2590abb81 ported v4l-utils to Qt5. Unfortunately, they included
it into libv4l variant, increasing the closure size for sane-backends.
This removes the GUI support from the library.
---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 81797ed70cea..bc2c066ecfe1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12346,6 +12346,7 @@ in
   };
 
   libv4l = lowPrio (v4l-utils.override {
+    withGUI = false;
     withUtils = false;
   });
 

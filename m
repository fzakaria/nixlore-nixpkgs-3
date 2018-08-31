From: "Philipp Steinpass" <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] steam: Add python3 to runtime for steam play / proton
Date: Fri, 31 Aug 2018 10:47:39 +0000
Message-ID: <45855.patch.f563a3b2a940@nixpkgs.nixlore.dev>
In-Reply-To: <45855@nixpkgs.nixlore.dev>
References: <45855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45855/commits/f563a3b2a940c40ecaaff86ee223ccdc20ebb22b
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/steam/chrootenv.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/games/steam/chrootenv.nix b/pkgs/games/steam/chrootenv.nix
index 4de5f6608186..2762155d63ce 100644
--- a/pkgs/games/steam/chrootenv.nix
+++ b/pkgs/games/steam/chrootenv.nix
@@ -23,6 +23,8 @@ let
       # Open URLs
       xdg_utils
       iana-etc
+      # Steam Play / Proton
+      python3
     ] ++ lib.optional withJava jdk
       ++ lib.optional withPrimus primus
       ++ extraPkgs pkgs;

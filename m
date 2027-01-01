From: "Patrick Shaw" <mail@patrickshaw.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aw-server-rust: enable on darwin
Date: Fri, 01 Jan 2027 17:38:00 +0000
Message-ID: <610232.patch.e32c3372ccea@nixpkgs.nixlore.dev>
In-Reply-To: <610232@nixpkgs.nixlore.dev>
References: <610232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610232/commits/e32c3372cceae398c2c1407e2beb58289d3c22b9
X-GitHub-Login: PatrickShaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and passes the aw-server tests on aarch64-darwin. Only aw-watcher-window and aw-qt need pyobjc, not
the server, so it's fine to allow the server.
---
 pkgs/applications/office/activitywatch/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/office/activitywatch/default.nix b/pkgs/applications/office/activitywatch/default.nix
index a8b1e711010b..93aaa2229310 100644
--- a/pkgs/applications/office/activitywatch/default.nix
+++ b/pkgs/applications/office/activitywatch/default.nix
@@ -236,7 +236,7 @@ rec {
       homepage = "https://github.com/ActivityWatch/aw-server-rust";
       maintainers = with lib.maintainers; [ huantian ];
       mainProgram = "aw-server";
-      platforms = lib.platforms.linux;
+      platforms = lib.platforms.linux ++ lib.platforms.darwin;
       license = lib.licenses.mpl20;
     };
   };

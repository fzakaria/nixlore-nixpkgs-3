From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] logdy: fix build
Date: Sun, 27 Dec 2026 10:16:15 +0000
Message-ID: <607980.patch.53e6567ad9e0@nixpkgs.nixlore.dev>
In-Reply-To: <607980@nixpkgs.nixlore.dev>
References: <607980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607980/commits/53e6567ad9e058ab30374404b02e55fe42bd59d8
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lo/logdy/package.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/by-name/lo/logdy/package.nix b/pkgs/by-name/lo/logdy/package.nix
index 2cb590c4a8db..c83eece7544f 100644
--- a/pkgs/by-name/lo/logdy/package.nix
+++ b/pkgs/by-name/lo/logdy/package.nix
@@ -51,6 +51,7 @@ buildGoModule (finalAttrs: {
       skippedTests = [
         "TestClientLoad" # index out of range
         "TestLogdyE2E_(No|Stdin)Command" # hang forever
+        "TestStartWebServerWarnsAboutAnalyticsAndChecksUpdates" # wwe have disabled it
       ];
     in
     [

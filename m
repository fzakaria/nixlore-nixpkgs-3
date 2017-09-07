From: "roblabla" <robinlambertz+dev@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] gitlab: Mark as broken
Date: Thu, 07 Sep 2017 10:32:32 +0000
Message-ID: <29074.patch.47b0f2e09546@nixpkgs.nixlore.dev>
In-Reply-To: <29074@nixpkgs.nixlore.dev>
References: <29074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29074/commits/47b0f2e095465de6b4069fac8562b2aa1c678f3c
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 05b88794640acfaad132cdca767152155e725a99)
---
 pkgs/applications/version-management/gitlab/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/version-management/gitlab/default.nix b/pkgs/applications/version-management/gitlab/default.nix
index 1acd69a4a8b0..8496241253a2 100644
--- a/pkgs/applications/version-management/gitlab/default.nix
+++ b/pkgs/applications/version-management/gitlab/default.nix
@@ -72,6 +72,7 @@ let
     inherit ruby;
     gemdir = ./.;
     meta = with lib; {
+      broken = true;
       homepage = http://www.gitlab.com/;
       platforms = platforms.linux;
       maintainers = with maintainers; [ fpletz ];

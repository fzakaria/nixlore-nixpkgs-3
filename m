From: "Christian Kauhaus" <kc@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] Fix systemd dependency cycle
Date: Tue, 26 Apr 2016 09:00:39 +0000
Message-ID: <14995.patch.0389459b969e@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/0389459b969e44d8b740b81092686d2e3a01ed66
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #19852
---
 nixos/modules/flyingcircus/manage/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/manage/default.nix b/nixos/modules/flyingcircus/manage/default.nix
index a8a8a4be680f..56f8395da64a 100644
--- a/nixos/modules/flyingcircus/manage/default.nix
+++ b/nixos/modules/flyingcircus/manage/default.nix
@@ -58,7 +58,6 @@ with lib;
 
       systemd.timers.fc-manage = {
         description = "Timer for fc-manage";
-        wants = [ "network-online.target" ];
         after = [ "network-online.target" ];
         wantedBy = [ "timers.target" ];
         enable = true;

From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] More convenience utilities: atop and sysstat
Date: Tue, 26 Apr 2016 09:00:44 +0000
Message-ID: <14995.patch.6ff2461172e8@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/6ff2461172e858e9af69c9c32ceb263fb1e3cbba
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/platform/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 9bb95dfc8c32..e2d5f93a1fb1 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -135,6 +135,7 @@ in
     sound.enable = false;
 
     environment.systemPackages = with pkgs; [
+        atop
         bind
         cyrus_sasl
         db
@@ -154,6 +155,7 @@ in
         python27Packages.virtualenv
         python3
         screen
+        sysstat
         tcpdump
         tree
         vim

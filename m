From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] Put our general tmpfile cleanup in place.
Date: Tue, 26 Apr 2016 09:01:39 +0000
Message-ID: <14995.patch.ed0bc8c04dcf@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/ed0bc8c04dcf942cd0a493073c414a74f01547a7
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Re #20505
---
 nixos/modules/flyingcircus/platform/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/flyingcircus/platform/default.nix b/nixos/modules/flyingcircus/platform/default.nix
index 10e2e91ee93c..5965566f5a20 100644
--- a/nixos/modules/flyingcircus/platform/default.nix
+++ b/nixos/modules/flyingcircus/platform/default.nix
@@ -269,5 +269,11 @@ in
     services.nixosManual.enable = false;
     services.openssh.enable = true;
     services.nscd.enable = true;
-  };
+
+    systemd.tmpfiles.rules = [
+      "R /tmp/* - - - 3d"
+      "x /tmp/lost+found"
+      "R /var/tmp/* - - - 7d"];
+
+    };
 }

From: "Christian Theune" <ct@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] Allow users to trigger the management command.
Date: Tue, 26 Apr 2016 09:01:06 +0000
Message-ID: <14995.patch.ad4a09abc45e@nixpkgs.nixlore.dev>
In-Reply-To: <14995@nixpkgs.nixlore.dev>
References: <14995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14995/commits/ad4a09abc45e013745d9fa5a0f6700346495e788
X-GitHub-Login: plumps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/flyingcircus/platform/user.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/nixos/modules/flyingcircus/platform/user.nix b/nixos/modules/flyingcircus/platform/user.nix
index 04ddc64923db..bb18091b2394 100644
--- a/nixos/modules/flyingcircus/platform/user.nix
+++ b/nixos/modules/flyingcircus/platform/user.nix
@@ -186,6 +186,12 @@ in
 
       # Allow unrestricted access to super admins
       %admins ALL=(ALL) PASSWD: ALL
+
+      # Allow applying config and restarting services to service users
+      Cmnd_Alias  FCMANAGE = ${pkgs.systemd}/bin/systemctl start fc-manage
+      %sudo-srv ALL=(root) FCMANAGE
+      %service  ALL=(root) FCMANAGE
+
     '';
 
   };

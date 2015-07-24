From: "Tuomas Tynkkynen" <tuomas.tynkkynen@iki.fi>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/rogue: Set WorkingDirectory to /tmp
Date: Fri, 24 Jul 2015 22:00:28 +0000
Message-ID: <8978.patch.1947179036c7@nixpkgs.nixlore.dev>
In-Reply-To: <8978@nixpkgs.nixlore.dev>
References: <8978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8978/commits/1947179036c7473b735f378ea91916a67e73753d
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Otherwise we can get an ugly /rogue.scr in the root of the filesystem
hierarchy.
---
 nixos/modules/services/misc/rogue.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/misc/rogue.nix b/nixos/modules/services/misc/rogue.nix
index ed8da8a518ff..aae02e384c97 100644
--- a/nixos/modules/services/misc/rogue.nix
+++ b/nixos/modules/services/misc/rogue.nix
@@ -52,6 +52,7 @@ in
             TTYPath = "/dev/${cfg.tty}";
             TTYReset = true;
             TTYVTDisallocate = true;
+            WorkingDirectory = "/tmp";
             Restart = "always";
           };
       };

From: "Peter Hoeg" <peter@speartail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] set /etc/timezone as well
Date: Tue, 29 Mar 2016 03:54:06 +0000
Message-ID: <14285.patch.d61be8811bf7@nixpkgs.nixlore.dev>
In-Reply-To: <14285@nixpkgs.nixlore.dev>
References: <14285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14285/commits/d61be8811bf719f102fcdb7e04c91cb1819eebcc
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/timezone.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/timezone.nix b/nixos/modules/config/timezone.nix
index b9844b4adade..6e0564efe71d 100644
--- a/nixos/modules/config/timezone.nix
+++ b/nixos/modules/config/timezone.nix
@@ -44,6 +44,8 @@ in
         mode = "direct-symlink";
       };
 
+    environment.etc.timezone.text = config.time.timeZone;
+
     environment.etc.zoneinfo.source = "${pkgs.tzdata}/share/zoneinfo";
 
   };

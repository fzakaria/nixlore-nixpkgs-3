From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] restore zabbix22
Date: Thu, 02 Nov 2017 09:15:18 +0000
Message-ID: <31123.patch.5d166acdc86a@nixpkgs.nixlore.dev>
In-Reply-To: <31123@nixpkgs.nixlore.dev>
References: <31123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31123/commits/5d166acdc86a13b12782a9f682ef2b52b505e075
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb12e389255c..be25460c0dbd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12135,6 +12135,9 @@ with pkgs;
 
   zabbix = recurseIntoAttrs (callPackages ../servers/monitoring/zabbix {});
 
+  zabbix22 = callPackage ../servers/monitoring/zabbix/2.2.nix { };
+
+
   ### OS-SPECIFIC
 
   afuse = callPackage ../os-specific/linux/afuse { };

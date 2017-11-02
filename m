From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Revert "nixos/zabbix: Disable pcre.jit due to issue #31451"
Date: Thu, 02 Nov 2017 09:15:16 +0000
Message-ID: <31123.patch.35832899b51d@nixpkgs.nixlore.dev>
In-Reply-To: <31123@nixpkgs.nixlore.dev>
References: <31123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31123/commits/35832899b51d6b0270a809f6bf0e67dad6d9d894
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 8505c1cb24a15cb3d95bde5caa72786522b441fd.
pcre jit has been fixed
---
 nixos/modules/services/web-servers/apache-httpd/zabbix.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/web-servers/apache-httpd/zabbix.nix b/nixos/modules/services/web-servers/apache-httpd/zabbix.nix
index 5f4295478f71..b0c9ee262fa3 100644
--- a/nixos/modules/services/web-servers/apache-httpd/zabbix.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/zabbix.nix
@@ -31,9 +31,6 @@ in
       post_max_size = 32M
       max_execution_time = 300
       max_input_time = 300
-
-      ; https://github.com/NixOS/nixpkgs/issues/31451
-      pcre.jit = false
     '';
 
   extraConfig = ''

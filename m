From: "Sarah Brofeldt" <sbrofeldt@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] nixos/zabbix: Disable pcre.jit due to issue #31451
Date: Thu, 02 Nov 2017 09:15:14 +0000
Message-ID: <31123.patch.8505c1cb24a1@nixpkgs.nixlore.dev>
In-Reply-To: <31123@nixpkgs.nixlore.dev>
References: <31123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31123/commits/8505c1cb24a15cb3d95bde5caa72786522b441fd
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/zabbix.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/services/web-servers/apache-httpd/zabbix.nix b/nixos/modules/services/web-servers/apache-httpd/zabbix.nix
index b0c9ee262fa3..5f4295478f71 100644
--- a/nixos/modules/services/web-servers/apache-httpd/zabbix.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/zabbix.nix
@@ -31,6 +31,9 @@ in
       post_max_size = 32M
       max_execution_time = 300
       max_input_time = 300
+
+      ; https://github.com/NixOS/nixpkgs/issues/31451
+      pcre.jit = false
     '';
 
   extraConfig = ''

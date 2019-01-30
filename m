From: "Aaron Andersen" <aaron@fosslib.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/httpd: check config syntax validity with `httpd -t` in preStart
Date: Wed, 30 Jan 2019 01:10:22 +0000
Message-ID: <54911.patch.53bd2ff44a58@nixpkgs.nixlore.dev>
In-Reply-To: <54911@nixpkgs.nixlore.dev>
References: <54911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54911/commits/53bd2ff44a58e6d8e7810fdcf471496af58e27d3
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/apache-httpd/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/services/web-servers/apache-httpd/default.nix b/nixos/modules/services/web-servers/apache-httpd/default.nix
index 2d6ed8530745..ba3f0c929a8b 100644
--- a/nixos/modules/services/web-servers/apache-httpd/default.nix
+++ b/nixos/modules/services/web-servers/apache-httpd/default.nix
@@ -720,6 +720,8 @@ in
             ''}
             mkdir -m 0700 -p ${mainCfg.logDir}
 
+            ${httpd}/bin/httpd -f ${httpdConf} -t
+
             # Get rid of old semaphores.  These tend to accumulate across
             # server restarts, eventually preventing it from restarting
             # successfully.

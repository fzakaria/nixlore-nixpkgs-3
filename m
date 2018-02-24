From: "Benjamin Smith" <polynomial@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] Remove environment setting, use list of strings instead
Date: Sat, 24 Feb 2018 05:29:23 +0000
Message-ID: <35443.patch.e5b74430cc95@nixpkgs.nixlore.dev>
In-Reply-To: <35443@nixpkgs.nixlore.dev>
References: <35443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35443/commits/e5b74430cc95d670655567796c59a264e47bcdce
X-GitHub-Login: polynomial
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-servers/tomcat.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-servers/tomcat.nix b/nixos/modules/services/web-servers/tomcat.nix
index f7cc72297434..2f86b660d2fa 100644
--- a/nixos/modules/services/web-servers/tomcat.nix
+++ b/nixos/modules/services/web-servers/tomcat.nix
@@ -365,7 +365,7 @@ in
         ] ++ extraEnvironment;
         ExecStart = "${tomcat}/bin/startup.sh";
         ExecStop = "${tomcat}/bin/shutdown.sh";
-      } // (optionalAttrs (cfg.environment != null) cfg.environment);
+      };
     };
   };
 }

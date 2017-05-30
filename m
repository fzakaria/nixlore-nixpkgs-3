From: "WilliButz" <wbutz@cyberfnord.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] prometheus-postfix-exporter: makeWrapper -> nativeBuildInputs
Date: Tue, 30 May 2017 14:21:11 +0000
Message-ID: <26240.patch.fdee4484861f@nixpkgs.nixlore.dev>
In-Reply-To: <26240@nixpkgs.nixlore.dev>
References: <26240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26240/commits/fdee4484861f9db0acafab0a1b13f1d81adc8ea7
X-GitHub-Login: carlosdagos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/postfix-exporter.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/postfix-exporter.nix b/pkgs/servers/monitoring/prometheus/postfix-exporter.nix
index ccf41f5f4962..3c2f01c0a5ce 100644
--- a/pkgs/servers/monitoring/prometheus/postfix-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/postfix-exporter.nix
@@ -13,7 +13,8 @@ buildGoPackage rec {
     sha256 = "1p2j66jzzgyv2w832pw57g02vrac6ldrblqllgwyy0i8krb3ibyz";
   };
 
-  buildInputs = [ systemd makeWrapper ];
+  nativeBuildInputs = [ makeWrapper ];
+  buildInputs = [ systemd ];
 
   goDeps = ./postfix-exporter-deps.nix;
 

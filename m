From: "Philipp Riegger" <stoile@anderedomain.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-tor-exporter: 0.3 -> 0.4
Date: Fri, 28 Jun 2019 11:24:43 +0000
Message-ID: <63891.patch.8172b334b9fb@nixpkgs.nixlore.dev>
In-Reply-To: <63891@nixpkgs.nixlore.dev>
References: <63891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63891/commits/8172b334b9fb02dfa3eabef844f1adad5f44e30a
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/tor-exporter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/tor-exporter.nix b/pkgs/servers/monitoring/prometheus/tor-exporter.nix
index 88f469ebe179..ef971ce04746 100644
--- a/pkgs/servers/monitoring/prometheus/tor-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/tor-exporter.nix
@@ -2,7 +2,7 @@
 
 python3Packages.buildPythonApplication rec {
   name = "tor-exporter-${version}";
-  version = "0.3";
+  version = "0.4";
 
   # Just a single .py file to use as the application's main entry point.
   format = "other";
@@ -11,7 +11,7 @@ python3Packages.buildPythonApplication rec {
     rev = "v${version}";
     owner = "atx";
     repo = "prometheus-tor_exporter";
-    sha256 = "0d7pk8s8ya2pm8b4ijbfdniqcbd3vqy15dlhnmaf4wgb51pmm5yv";
+    sha256 = "1gzf42z0cgdqijbi9cwpjkqzkvnabaxkkfa5ac5h27r3pxx3q4n0";
   };
 
   propagatedBuildInputs = with python3Packages; [ prometheus_client stem retrying ];

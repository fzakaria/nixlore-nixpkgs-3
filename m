From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] nixosTests.geoserver: fix test
Date: Sun, 11 Jan 2026 05:18:13 +0000
Message-ID: <478929.patch.cb32240bab26@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/cb32240bab263b23cca1153ca75aff6e54c430dc
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/geoserver.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/geoserver.nix b/nixos/tests/geoserver.nix
index 06bc8ec5a54c..95579c77dfae 100644
--- a/nixos/tests/geoserver.nix
+++ b/nixos/tests/geoserver.nix
@@ -71,7 +71,7 @@ in
       service_name = "geoserver"
       try:
         print(f"Launching service {service_name}...")
-        machine.execute(f"systemctl start {service_name} > tee {log_file} 2>&1")
+        machine.succeed(f"systemctl start {service_name}")
         machine.wait_until_succeeds(f"{CURL_CMD} {BASE_URL_SERVICE} 2>&1", timeout=60)
         yield
       finally:

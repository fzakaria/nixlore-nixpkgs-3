From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.geoserver: fix test
Date: Sun, 20 Dec 2026 08:37:05 +0000
Message-ID: <604981.patch.5438c31052be@nixpkgs.nixlore.dev>
In-Reply-To: <604981@nixpkgs.nixlore.dev>
References: <604981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604981/commits/5438c31052bedbd36e569cb5e86c9934afe117f6
X-GitHub-Login: r-ryantm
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

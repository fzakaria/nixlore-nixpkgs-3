From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.geoserver: fix test
Date: Sun, 20 Dec 2026 20:31:39 +0000
Message-ID: <605191.patch.a7c870efba9c@nixpkgs.nixlore.dev>
In-Reply-To: <605191@nixpkgs.nixlore.dev>
References: <605191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605191/commits/a7c870efba9ca799eb2d0039aedd2db3ed2bb417
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5438c31052bedbd36e569cb5e86c9934afe117f6)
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

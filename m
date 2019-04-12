From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] tests: add a way to retrieve test driver
Date: Fri, 12 Apr 2019 07:54:33 +0000
Message-ID: <59342.patch.127c4a476b45@nixpkgs.nixlore.dev>
In-Reply-To: <59342@nixpkgs.nixlore.dev>
References: <59342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59342/commits/127c4a476b45fc61b4c447c22f4f8e5824d1e341
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon test failure, I sometimes want to access the VM to check
artifacts/rerun tests.

This allows to get path to the test driver via:
nixosTests.mptcp.driver.outPath
---
 nixos/lib/testing.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/lib/testing.nix b/nixos/lib/testing.nix
index 767068771036..915ad5901a50 100644
--- a/nixos/lib/testing.nix
+++ b/nixos/lib/testing.nix
@@ -77,6 +77,8 @@ in rec {
             mv $i $out/coverage-data/$(dirname $(dirname $i))
           done
         '';
+
+        inherit driver;
     };
 
 

From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.requests2: add extra dependencies
Date: Wed, 22 Feb 2017 13:28:57 +0000
Message-ID: <23076.patch.5fbeb1657b69@nixpkgs.nixlore.dev>
In-Reply-To: <23076@nixpkgs.nixlore.dev>
References: <23076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23076/commits/5fbeb1657b692ef6329c20dc7e7c1bec2e04803a
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f40df8ca96dc..651b2ae740d7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21950,7 +21950,9 @@ in {
       sha256 = "5722cd09762faa01276230270ff16af7acf7c5c45d623868d9ba116f15791ce8";
     };
 
-    nativeBuildInputs = [ self.pytest ];
+    checkInputs = with self; [ pytest ];
+    propagatedBuildInputs = with self; [ certifi cryptography idna pysocks ];
+
     # sadly, tests require networking
     doCheck = false;
 

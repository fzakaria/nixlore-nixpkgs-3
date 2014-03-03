From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] sorl: Describe test failures
Date: Mon, 03 Mar 2014 18:07:48 +0000
Message-ID: <1872.patch.347681ef74c4@nixpkgs.nixlore.dev>
In-Reply-To: <1872@nixpkgs.nixlore.dev>
References: <1872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1872/commits/347681ef74c4787052b442b5f6e60c3baa8b20f2
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index fef5a7aac239..4e444d939fdb 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6609,6 +6609,7 @@ pythonPackages = modules // import ./python-packages-generated.nix {
       sha256 = "050b9kzbx7jvs3qwfxxshhis090hk128maasy8pi5wss6nx5kyw4";
     };
 
+    # Disabled due to an improper configuration error when tested against django. This looks like something broken in the test cases for sorl.
     doCheck = false;
 
     meta = {

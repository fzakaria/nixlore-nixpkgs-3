From: "Roman Volosatovs" <rvolosatovs@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] pythonPackages.pylast: refactor
Date: Sat, 24 Jun 2017 21:44:54 +0000
Message-ID: <26825.patch.a508e62b0259@nixpkgs.nixlore.dev>
In-Reply-To: <26825@nixpkgs.nixlore.dev>
References: <26825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26825/commits/a508e62b0259d9ea20f126c9a6de48da045ff15a
X-GitHub-Login: rvolosatovs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update homepage
- Add rvolosatovs to maintainers
- Fix test comment
---
 pkgs/top-level/python-packages.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 7235ae0a3625..1acc26b4ac68 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12940,10 +12940,14 @@ in {
       six
     ];
 
+    # tests require last.fm credentials
+    doCheck = false;
+
     meta = {
-      homepage = http://code.google.com/p/pylast/;
+      homepage = "https://github.com/pylast/pylast";
       description = "A python interface to last.fm (and compatibles)";
       license = licenses.asl20;
+      maintainers = with maintainers; [ rvolosatovs ];
     };
   };
 

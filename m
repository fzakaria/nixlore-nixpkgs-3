From: "Valentin Lorentz" <progval+github@progval.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python: limnoria: Mark as broken on Darwin
Date: Sat, 11 Apr 2020 12:22:32 +0000
Message-ID: <84989.patch.029b53baee2e@nixpkgs.nixlore.dev>
In-Reply-To: <84989@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989/commits/029b53baee2e54c4d3da813c778c63c936b2cfb1
X-GitHub-Login: progval
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/limnoria/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
index 52081642d8d7..14ff86967a2e 100644
--- a/pkgs/development/python-modules/limnoria/default.nix
+++ b/pkgs/development/python-modules/limnoria/default.nix
@@ -54,6 +54,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/ProgVal/Limnoria";
     license = licenses.bsd3;
     maintainers = with maintainers; [ goibhniu ];
+    broken = stdenv.isDarwin;
   };
 
 }

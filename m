From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] pythonPackages.hidapi: specify licenses
Date: Tue, 31 Mar 2015 20:34:16 +0000
Message-ID: <7110.patch.5e41717e00b0@nixpkgs.nixlore.dev>
In-Reply-To: <7110@nixpkgs.nixlore.dev>
References: <7110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7110/commits/5e41717e00b08cdbb354bb21bda827aad7ad2732
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 82906a04631b..29cd0350bd6e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7560,7 +7560,7 @@ let
        '';
     meta = with stdenv.lib;
       { description = "A Cython interface to the HIDAPI from https://github.com/signal11/hidapi";
-        license = licenses.free;
+        license = with licenses; [ bsd3 gpl3 ]; # or custom license
         maintainer = [ maintainers.emery ];
       };
   };

From: "Jonathan Ringer" <jonringer117@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.gym: disable due to missing dependencies
Date: Mon, 16 Dec 2019 06:42:22 +0000
Message-ID: <75749.patch.c8f8320c0931@nixpkgs.nixlore.dev>
In-Reply-To: <75749@nixpkgs.nixlore.dev>
References: <75749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75749/commits/c8f8320c0931950c60eeacb70a7a605c4d91120d
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/gym/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/gym/default.nix b/pkgs/development/python-modules/gym/default.nix
index d90ded1fb5fa..19e07f68f959 100644
--- a/pkgs/development/python-modules/gym/default.nix
+++ b/pkgs/development/python-modules/gym/default.nix
@@ -29,5 +29,6 @@ buildPythonPackage rec {
     homepage = https://gym.openai.com/;
     license = licenses.mit;
     maintainers = with maintainers; [ hyphon81 ];
+    broken = true; # now requires opencv-python, but it's unavailable
   };
 }

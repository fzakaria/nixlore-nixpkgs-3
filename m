From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] oracle-instantclient: disable building on hydra
Date: Tue, 22 May 2018 00:07:03 +0000
Message-ID: <40900.patch.9770699ebd11@nixpkgs.nixlore.dev>
In-Reply-To: <40900@nixpkgs.nixlore.dev>
References: <40900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40900/commits/9770699ebd11bb5235a59d1f247faea3f9e601b1
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we requireFile, so hydra can't build it anyways.
---
 pkgs/development/libraries/oracle-instantclient/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/oracle-instantclient/default.nix b/pkgs/development/libraries/oracle-instantclient/default.nix
index 16a9d6af5ba6..7e0f2e1cf903 100644
--- a/pkgs/development/libraries/oracle-instantclient/default.nix
+++ b/pkgs/development/libraries/oracle-instantclient/default.nix
@@ -56,5 +56,6 @@ in stdenv.mkDerivation rec {
     license = licenses.unfree;
     platforms = [ "x86_64-linux" ];
     maintainers = with maintainers; [ pesterhazy flokli ];
+    hydraPlatforms = [];
   };
 }

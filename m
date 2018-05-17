From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/11] oracle-instantclient: disable building on hydra
Date: Thu, 17 May 2018 19:15:17 +0000
Message-ID: <40695.patch.047c7abe8e32@nixpkgs.nixlore.dev>
In-Reply-To: <40695@nixpkgs.nixlore.dev>
References: <40695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40695/commits/047c7abe8e32b6a33017d9fc93b3453264f5aa6a
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

we requireFile, so hydra can't build it anyways.

(cherry picked from commit 9770699ebd11bb5235a59d1f247faea3f9e601b1)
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

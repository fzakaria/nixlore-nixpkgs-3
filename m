From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] record where patch came from
Date: Tue, 23 May 2017 11:00:03 +0000
Message-ID: <26015.patch.9caba0df4935@nixpkgs.nixlore.dev>
In-Reply-To: <26015@nixpkgs.nixlore.dev>
References: <26015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26015/commits/9caba0df49357192d3ee73db6a33e6c3beef497f
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/abiword/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
index b2e3e6ec507e..f10fcac3535b 100644
--- a/pkgs/applications/office/abiword/default.nix
+++ b/pkgs/applications/office/abiword/default.nix
@@ -12,6 +12,7 @@ stdenv.mkDerivation rec {
     sha256 = "08imry821g81apdwym3gcs4nss0l9j5blqk31j5rv602zmcd9gxg";
   };
 
+  ## patch from https://gitweb.gentoo.org/repo/gentoo.git/commit/?id=12776b3b9276b01f3e8e6d3157157177fce8f17c
   patches = [ ./abiword-3.0.2-fix-nullptr-c++98.patch ];
 
   enableParallelBuilding = true;

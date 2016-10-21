From: "Michal Kawalec" <michal@monad.cat>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] use gnutls openconnect by default
Date: Fri, 21 Oct 2016 12:29:22 +0000
Message-ID: <19752.patch.f3307cd2fa58@nixpkgs.nixlore.dev>
In-Reply-To: <19752@nixpkgs.nixlore.dev>
References: <19752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19752/commits/f3307cd2fa58decf0861869e99b196596b8ee0ec
X-GitHub-Login: mkawalec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10cb40df3bf1..3e0c3c96c9a9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4016,7 +4016,7 @@ in
     SDL = SDL_sixel;
   };
 
-  openconnect = openconnect_openssl;
+  openconnect = openconnect_gnutls;
 
   openconnect_openssl = callPackage ../tools/networking/openconnect.nix {
     gnutls = null;

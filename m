From: "Eric Norris" <erictnorris@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Disable NS in emacs-nox
Date: Thu, 02 Jan 2020 17:15:35 +0000
Message-ID: <76830.patch.5e7131bcc673@nixpkgs.nixlore.dev>
In-Reply-To: <76830@nixpkgs.nixlore.dev>
References: <76830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76830/commits/5e7131bcc6738f2db90f0a8d2955507c566b71be
X-GitHub-Login: ericnorris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ef9531719eb1..049d0bfab9f7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18613,6 +18613,7 @@ in
 
   emacs26-nox = lowPrio (appendToName "nox" (emacs26.override {
     withX = false;
+    withNS = false;
     withGTK2 = false;
     withGTK3 = false;
   }));

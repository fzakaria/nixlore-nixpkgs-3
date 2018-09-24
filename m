From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] libreoffice-still: don't require old poppler
Date: Mon, 24 Sep 2018 03:56:51 +0000
Message-ID: <47261.patch.6ba9cf22eed3@nixpkgs.nixlore.dev>
In-Reply-To: <47261@nixpkgs.nixlore.dev>
References: <47261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47261/commits/6ba9cf22eed32ad2470464d9f290cef76c5a5b94
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9f9685400582..52d9a6bfc829 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17368,7 +17368,6 @@ with pkgs;
   });
   libreoffice-still-unwrapped = callPackage ../applications/office/libreoffice/still.nix
   (libreoffice-args // {
-      poppler = poppler_0_61;
   });
 
   libreoffice-fresh = lowPrio (callPackage ../applications/office/libreoffice/wrapper.nix {

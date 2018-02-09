From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] linuxPackages.kernel: add feature.debug flag for enabling DEBUG_INFO
Date: Fri, 09 Feb 2018 22:41:17 +0000
Message-ID: <34791.patch.d7b078bbf7b9@nixpkgs.nixlore.dev>
In-Reply-To: <34791@nixpkgs.nixlore.dev>
References: <34791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34791/commits/d7b078bbf7b907285e19f500c7a16e382e2d5706
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel/common-config.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index fb846f32a5c5..c5671c8f9d2c 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -699,5 +699,9 @@ with stdenv.lib;
     DEBUG_MEMORY_INIT? y
   ''}
 
+  ${optionalString (features.debug or false)  ''
+    DEBUG_INFO y
+  ''}
+
   ${extraConfig}
 ''

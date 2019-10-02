From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kconfig: vulnix: patch name is CVE number
Date: Wed, 02 Oct 2019 21:53:16 +0000
Message-ID: <70288.patch.3e7cb73856fc@nixpkgs.nixlore.dev>
In-Reply-To: <70288@nixpkgs.nixlore.dev>
References: <70288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70288/commits/3e7cb73856fc452ca1183a0d1ea0114127126863
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/kde-frameworks/kconfig.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/kde-frameworks/kconfig.nix b/pkgs/development/libraries/kde-frameworks/kconfig.nix
index 210f4f413293..8fda14b0b648 100644
--- a/pkgs/development/libraries/kde-frameworks/kconfig.nix
+++ b/pkgs/development/libraries/kde-frameworks/kconfig.nix
@@ -11,7 +11,7 @@ mkDerivation {
     (fetchpatch {
       url = "https://cgit.kde.org/kconfig.git/patch/?id=5d3e71b1d2ecd2cb2f910036e614ffdfc895aa22";
       sha256 = "0vzrwkv3l8dlr786l6h0hqq208i6i1fbnsifi5b36d3732fqbq89";
-      name = "kconfig-D22979.patch";
+      name = "CVE-2019-14744.patch";
     })
   ];
   nativeBuildInputs = [ extra-cmake-modules ];

From: "Danny Wilson" <danny@prime.vc>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_18/31]_Disable_inotify_support_on_SunOS:_it=E2=80=99s_Li?= =?utf-8?q?nux-specific._This_amazingly_fixes_the_coreutils_build_on_Smart?= =?utf-8?q?OS.?=
Date: Mon, 16 Nov 2015 16:26:17 +0000
Message-ID: <11067.patch.caaded371351@nixpkgs.nixlore.dev>
In-Reply-To: <11067@nixpkgs.nixlore.dev>
References: <11067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11067/commits/caaded37135131d9a282d66fd44591caf5b169c7
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index bd0d1b928570..9f763115f9a9 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -36,6 +36,8 @@ let
          touch -r src/stat.c src/tail.c
        '';
 
+    configureFlags = optionalString stdenv.isSunOS "ac_cv_func_inotify_init=no";
+
     nativeBuildInputs = [ perl ];
     buildInputs = [ gmp ]
       ++ optional aclSupport acl

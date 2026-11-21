From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] nixos/movim: include forgotten flags
Date: Sat, 21 Nov 2026 05:45:40 +0000
Message-ID: <591174.patch.4fb38ba08624@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/4fb38ba086247a74740323a2d954eef71245c6e6
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054540.5i-5lWHNH0gtNa3P1lDFSV55Xoy1Hwq0P9MVWG5Kk4A@z>

---
 nixos/modules/services/web-apps/movim.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 34ca2a706de9..7294748cbf89 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -883,14 +883,14 @@ in
         ''
         + lib.optionalString (podConfigFlags != "") (
           let
-            flags = lib.concatStringsSep " " (
+            flags = lib.escapeShellArgs (
               [ "--no-interaction" ]
               ++ lib.optional cfg.debug "-vvv"
               ++ lib.optional (!cfg.debug && cfg.verbose) "-v"
             );
           in
           ''
-            ${lib.getExe cfg.finalPackage} config ${podConfigFlags}
+            ${lib.getExe cfg.finalPackage} ${flags} config ${podConfigFlags}
           ''
         );
       };

From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/15] nixos/movim: include forgotten flags
Date: Sat, 21 Nov 2026 05:45:40 +0000
Message-ID: <591174.patch.b3ec3b1def54@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/b3ec3b1def54b3df2f67bbb8c4902563dd4e9c39
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054540.W1-gQ9R3H2xeGA8fTuaR0EYnqt4Nn4laqRpiw__94BI@z>

---
 nixos/modules/services/web-apps/movim.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 34ca2a706de9..b8f20e67e43b 100644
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
-          ''
-            ${lib.getExe cfg.finalPackage} config ${podConfigFlags}
+          /* bash */ ''
+            ${lib.getExe cfg.finalPackage} ${flags} config ${podConfigFlags}
           ''
         );
       };

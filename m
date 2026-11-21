From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] nixos/movim: remove unneeded -n in xargs calls
Date: Sat, 21 Nov 2026 05:45:41 +0000
Message-ID: <591174.patch.eac6dff72f9a@nixpkgs.nixlore.dev>
In-Reply-To: <591174@nixpkgs.nixlore.dev>
References: <591174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591174/commits/eac6dff72f9a64b5ea71a5f2da3276bb0f5d6190
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261121054541.ZgIiNWqZXDZ4XDMZmnw2VRECdaFhV_hk-wR_HcpTdyc@z>

---
 nixos/modules/services/web-apps/movim.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index b8f20e67e43b..ffe4a8f3dde4 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -586,7 +586,7 @@ in
                     lib.optionalString enable /* bash */ ''
                       echo -n "Precompressing static files with Brotli …"
                       find ${appDir}/public -type f ${findTextFileNames} -print0 \
-                        | xargs -0 -P$NIX_BUILD_CORES -n1 -I{} \
+                        | xargs -0 -P$NIX_BUILD_CORES -I{} \
                             ${lib.getExe package} --keep --quality=${toString compressionLevel} --output={}.br {}
                       echo " done."
                     ''
@@ -602,7 +602,7 @@ in
                     lib.optionalString enable /* bash */ ''
                       echo -n "Precompressing static files with Gzip …"
                       find ${appDir}/public -type f ${findTextFileNames} -print0 \
-                        | xargs -0 -P$NIX_BUILD_CORES -n1 -I{} \
+                        | xargs -0 -P$NIX_BUILD_CORES -I{} \
                             ${lib.getExe package} -c -${toString compressionLevel} {} >{}.gz
                       echo " done."
                     ''

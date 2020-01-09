From: "Richard Marko" <srk@48.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] fixup! nixos/loolwsd: init
Date: Thu, 09 Jan 2020 18:02:10 +0000
Message-ID: <77383.patch.758a294eab35@nixpkgs.nixlore.dev>
In-Reply-To: <77383@nixpkgs.nixlore.dev>
References: <77383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77383/commits/758a294eab3527f334a87815b3803cba58ad376a
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/loolwsd/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/web-apps/loolwsd/default.nix b/nixos/modules/services/web-apps/loolwsd/default.nix
index 074f7668583f..a7ef10420233 100644
--- a/nixos/modules/services/web-apps/loolwsd/default.nix
+++ b/nixos/modules/services/web-apps/loolwsd/default.nix
@@ -118,7 +118,10 @@ in
       # Libreoffice lib directory (lotemplate) is kept separately because loolwsd expects that.
       preStart = ''
         rm -rf ${dataDir}/child-roots/*
-        if [ ! -L ${dataDir}/core  ] || [ "$(readlink ${dataDir}/core)" != "${corePkg}" ]; then
+        if [ ! -L ${dataDir}/core ] \
+           || [ ! -d ${dataDir}/systemplate ] \
+           || [ ! -d ${dataDir}/lotemplate ] \
+           || [ "$(readlink ${dataDir}/core)" != "${corePkg}" ]; then
           echo "Matching LibreOffice version not found, reinitializing systemplate, this may take a while ..."
           rm -rf ${dataDir}/{core,systemplate,lotemplate}
 

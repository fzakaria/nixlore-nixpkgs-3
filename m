From: "Logan Devine" <logan@zirco.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] gomuks-web: make reproducible
Date: Thu, 24 Dec 2026 02:23:38 +0000
Message-ID: <606749.patch.ff3b91fe035f@nixpkgs.nixlore.dev>
In-Reply-To: <606749@nixpkgs.nixlore.dev>
References: <606749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606749/commits/ff3b91fe035fe1851412c19cfea9b3579f1acde7
X-GitHub-Login: thetayloredman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/go/gomuks-web/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/go/gomuks-web/package.nix b/pkgs/by-name/go/gomuks-web/package.nix
index b51d703b115c..000908beb8f3 100644
--- a/pkgs/by-name/go/gomuks-web/package.nix
+++ b/pkgs/by-name/go/gomuks-web/package.nix
@@ -45,7 +45,8 @@ buildGoModule (finalAttrs: {
   postPatch = ''
     substituteInPlace ./web/build-wasm.sh \
       --replace-fail 'go.mau.fi/gomuks/version.Tag=$(git describe --exact-match --tags 2>/dev/null)' "go.mau.fi/gomuks/version.Tag=${finalAttrs.src.tag}" \
-      --replace-fail 'go.mau.fi/gomuks/version.Commit=$(git rev-parse HEAD)' "go.mau.fi/gomuks/version.Commit=unknown"
+      --replace-fail 'go.mau.fi/gomuks/version.Commit=$(git rev-parse HEAD)' "go.mau.fi/gomuks/version.Commit=unknown" \
+      --replace-fail 'go.mau.fi/gomuks/version.BuildTime=`date -Iseconds`' 'go.mau.fi/gomuks/version.BuildTime=$(date -u -d @$SOURCE_DATE_EPOCH -Iseconds)'
   '';
 
   doCheck = false;
@@ -58,7 +59,7 @@ buildGoModule (finalAttrs: {
   ldflags = [
     "-X 'go.mau.fi/gomuks/version.Tag=${finalAttrs.src.tag}'"
     "-X 'go.mau.fi/gomuks/version.Commit=unknown'"
-    "-X \"go.mau.fi/gomuks/version.BuildTime=$(date -Iseconds)\""
+    "-X 'go.mau.fi/gomuks/version.BuildTime=$(date -u -d @$SOURCE_DATE_EPOCH -Iseconds)'"
     "-X \"maunium.net/go/mautrix.GoModVersion=$(cat go.mod | grep 'maunium.net/go/mautrix ' | head -n1 | awk '{ print $2 })\""
   ];
 

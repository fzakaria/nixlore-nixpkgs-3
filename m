From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] zotero: remove onecrl download during build
Date: Tue, 29 Dec 2026 23:51:19 +0000
Message-ID: <609202.patch.79456463aa92@nixpkgs.nixlore.dev>
In-Reply-To: <609202@nixpkgs.nixlore.dev>
References: <609202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609202/commits/79456463aa92964483dd8c4d563106b5c3662e6e
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229235119.HGNb4Hy2JfTe_ost-lOchfmkOWCw_cQRG8J73s8jA3I@z>

Spurred by archive.org download rate limits reported in [1], I opt to
remove the onecrl download altogether. The rate limits were caused by
Firefox 140 being EOL, hence instead of Hydra, all users were building
Zotero locally.

As Zotero disables remote setting downloads, the clients will not fetch
updated revocation lists during runtime, and instead a reasonably
recent™️ list has to be provided at build time. This was crucial to
distrust the eMudhra certificates. But as we have to use immutable
download links for consistent builds and reproducibility, those only get
updated by hand.
Now we can rely again on the bundled revocation list in
Firefox, which is automatically updated and used on upstream Firefox
updates.

If another case of certificate compromise is urgent, we have to re-add
an updated onecrl list manually in this build script, whether we also
download a list in the meantime or not.

[1] https://github.com/NixOS/nixpkgs/issues/609634
---
 pkgs/by-name/zo/zotero/package.nix | 12 +++---------
 1 file changed, 3 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/zo/zotero/package.nix b/pkgs/by-name/zo/zotero/package.nix
index 854e777fe0a9..5017efe5df1f 100644
--- a/pkgs/by-name/zo/zotero/package.nix
+++ b/pkgs/by-name/zo/zotero/package.nix
@@ -41,13 +41,6 @@ let
     hash = "sha256-PmEuUsRkNMR53HOx6sdniSvZ3PKOYLT1BI2fmQQaqYs=";
   };
 
-  oneCrl = fetchurl {
-    # https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0 is probably mutable
-    url = "https://web.archive.org/web/20261222103533/https://firefox.settings.services.mozilla.com/v1/buckets/security-state/collections/onecrl/changeset?_expected=0";
-    name = "firefox-onecrl";
-    hash = "sha256-EBV2EqLrW5UtPkgitQnJU+0RGaIFMlENItwX9L3oCp8=";
-  };
-
   pname = "zotero";
   version = "11.0.0";
 
@@ -256,8 +249,9 @@ buildNpmPackage (finalAttrs: {
 
     patchShebangs --build app/ test/
 
-    substituteInPlace app/scripts/fetch_onecrl \
-      --replace-fail 'curl -sSf --retry 3 "$URL" -o "$tmp_file"' 'cp "${oneCrl}" "$tmp_file"'
+    # The published certificate revocation list is mutable, so just rely on the bundled Firefox one
+    substituteInPlace app/build.sh \
+       --replace-fail '"$CALLDIR/scripts/fetch_onecrl" defaults/settings/security-state/onecrl.json' ':'
 
     # The published plugin blocklist is mutable, so keep the one bundled in the source
     substituteInPlace app/build.sh \

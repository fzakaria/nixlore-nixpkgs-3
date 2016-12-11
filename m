From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] firefox-bin: fix updateScript
Date: Sun, 11 Dec 2016 12:11:25 +0000
Message-ID: <21064.patch.a3e503fe0f3b@nixpkgs.nixlore.dev>
In-Reply-To: <21064@nixpkgs.nixlore.dev>
References: <21064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21064/commits/a3e503fe0f3baa0d8cb935cac9e1c6e50aefbbef
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/firefox-bin/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/browsers/firefox-bin/default.nix b/pkgs/applications/networking/browsers/firefox-bin/default.nix
index d828a5486fd6..b768bfd61115 100644
--- a/pkgs/applications/networking/browsers/firefox-bin/default.nix
+++ b/pkgs/applications/networking/browsers/firefox-bin/default.nix
@@ -223,7 +223,7 @@ stdenv.mkDerivation {
                        tr " " ":"`; do
             # create an entry for every locale
             cat >> $tmpfile <<EOF
-            { url = "$url$version/$arch/`echo $line | cut -d":" -f3`";"
+            { url = "$url$version/$arch/`echo $line | cut -d":" -f3`";
               locale = "`echo $line | cut -d":" -f3 | sed "s/$arch\///" | sed "s/\/.*//"`";
               arch = "$arch";
               sha512 = "`echo $line | cut -d":" -f1`";

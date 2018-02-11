From: "Frederik Rietdijk" <fridh@fridh.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aspellWithDicts: don't --set ASPELL_CONFIG but use --add-flags
Date: Sun, 11 Feb 2018 20:06:01 +0000
Message-ID: <34856.patch.8ea665dfe7fc@nixpkgs.nixlore.dev>
In-Reply-To: <34856@nixpkgs.nixlore.dev>
References: <34856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34856/commits/8ea665dfe7fcd6326e9e41467ca6046424de3c64
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `ASPELL_CONF` blocks the user from using a aspell.conf file.
Flags on the other hand can still be overridden.
---
 pkgs/development/libraries/aspell/aspell-with-dicts.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/aspell/aspell-with-dicts.nix b/pkgs/development/libraries/aspell/aspell-with-dicts.nix
index fd5ccf9696cc..58a2772a9766 100644
--- a/pkgs/development/libraries/aspell/aspell-with-dicts.nix
+++ b/pkgs/development/libraries/aspell/aspell-with-dicts.nix
@@ -28,7 +28,7 @@ in buildEnv {
     pushd "${aspell}/bin"
     for prg in *; do
       if [ -f "$prg" ]; then
-        makeWrapper "${aspell}/bin/$prg" "$out/bin/$prg" --set ASPELL_CONF "dict-dir $out/lib/aspell"
+        makeWrapper "${aspell}/bin/$prg" "$out/bin/$prg" --add-flags "--dict-dir=$out/lib/aspell"
       fi
     done
     popd

From: "Igor Sharonov" <igsha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] languagetool: fix arguments passing
Date: Tue, 20 Jun 2017 19:29:51 +0000
Message-ID: <26729.patch.8506fc3653ec@nixpkgs.nixlore.dev>
In-Reply-To: <26729@nixpkgs.nixlore.dev>
References: <26729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26729/commits/8506fc3653ecf83c56da5e8993a40174c25b9d32
X-GitHub-Login: igsha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/languagetool/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/tools/text/languagetool/default.nix b/pkgs/tools/text/languagetool/default.nix
index 62d544ff4083..e08a5941ba9a 100644
--- a/pkgs/tools/text/languagetool/default.nix
+++ b/pkgs/tools/text/languagetool/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     for lt in languagetool{,-commandline,-server};do
     cat > $out/bin/$lt <<EXE
     #!${stdenv.shell}
-    ${jdk}/bin/java -cp $out/share/ -jar $out/share/$lt.jar $@
+    ${jdk}/bin/java -cp $out/share/ -jar $out/share/$lt.jar "\$@"
     EXE
     chmod +x $out/bin/$lt
     done

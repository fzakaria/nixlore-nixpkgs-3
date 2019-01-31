From: "Cray Elliott" <MP2E@archlinux.us>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] oldschool-runescape: update vm args
Date: Thu, 31 Jan 2019 10:13:20 +0000
Message-ID: <54985.patch.2486b7363e28@nixpkgs.nixlore.dev>
In-Reply-To: <54985@nixpkgs.nixlore.dev>
References: <54985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54985/commits/2486b7363e28dd104e30f3f29078f57b69f06f51
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/oldschool-runescape/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/games/oldschool-runescape/default.nix b/pkgs/games/oldschool-runescape/default.nix
index 7983223b98e6..41942f09b3f9 100644
--- a/pkgs/games/oldschool-runescape/default.nix
+++ b/pkgs/games/oldschool-runescape/default.nix
@@ -53,6 +53,7 @@ in stdenv.mkDerivation rec {
 
     exec ${jre}/bin/java -Dsun.java2d.uiScale=2.5 -Djava.class.path=$out/share/java/jagexappletviewer.jar \
                          -Dcom.jagex.config=http://oldschool.runescape.com/jav\_config.ws \
+                         -Xmx512m -Xss2m -XX:CompileThreshold=1500 -XX:+UseConcMarkSweepGC \
                          -Dhttps.protocols=TLSv1,TLSv1.1,TLSv1.2 \
                          jagexappletviewer \$USER/.jagexclient/images
     EOF

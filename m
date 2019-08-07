From: "Sam Willis" <gh@mail.samw.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] added QT_PLUGIN_PATH env to mixxx package
Date: Wed, 07 Aug 2019 16:32:59 +0000
Message-ID: <66284.patch.921da42bde35@nixpkgs.nixlore.dev>
In-Reply-To: <66284@nixpkgs.nixlore.dev>
References: <66284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66284/commits/921da42bde359b6a750d6a7c789612e0d1ffb6b3
X-GitHub-Login: sam-willis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/mixxx/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/audio/mixxx/default.nix b/pkgs/applications/audio/mixxx/default.nix
index d0c8f4d9ebec..0c0f94366120 100644
--- a/pkgs/applications/audio/mixxx/default.nix
+++ b/pkgs/applications/audio/mixxx/default.nix
@@ -36,6 +36,7 @@ mkDerivation rec {
 
   fixupPhase = ''
     wrapProgram $out/bin/mixxx \
+      --set QT_PLUGIN_PATH "${qtbase.bin}/${qtbase.qtPluginPrefix}" \
       --set LOCALE_ARCHIVE ${glibcLocales}/lib/locale/locale-archive;
   '';
 

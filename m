From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/19] qt6.qtdoc: use --replace-fail
Date: Sun, 09 Aug 2026 12:12:10 +0000
Message-ID: <550761.patch.8143ed4ad72f@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/8143ed4ad72fabeab4bbffeebe24949d01869fe8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121210.5nw1Tp9Cuq9TpWOCcGHlajDqn7QhA2cgiBAJEGhmSjA@z>

---
 pkgs/development/libraries/qt-6/modules/qtdoc.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtdoc.nix b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
index 5e35b4b5d5fb..d10253713588 100644
--- a/pkgs/development/libraries/qt-6/modules/qtdoc.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtdoc.nix
@@ -11,7 +11,7 @@ qtModule {
   postPatch = ''
     for file in $(grep -rl '$QT_INSTALL_DOCS'); do
       substituteInPlace $file \
-          --replace '$QT_INSTALL_DOCS' "${qtbase}/share/doc"
+          --replace-fail '$QT_INSTALL_DOCS' "${qtbase}/share/doc"
     done
   '';
   nativeBuildInputs = [ (qttools.override { withClang = true; }) ];

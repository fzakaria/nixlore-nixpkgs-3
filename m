From: "Christoph Hrdinka" <c.github@hrdinka.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] communi: fix .desktop file's `Exec` path
Date: Wed, 16 Mar 2016 14:28:55 +0000
Message-ID: <13960.patch.1f51e3b8afe4@nixpkgs.nixlore.dev>
In-Reply-To: <13960@nixpkgs.nixlore.dev>
References: <13960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13960/commits/1f51e3b8afe4f6cf2100ab6c4ff8165644a59332
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes `Exec` in `communi.desktop` from `/usr/bin/communi` to
`$out/bin/communi`.
---
 pkgs/applications/networking/irc/communi/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/networking/irc/communi/default.nix b/pkgs/applications/networking/irc/communi/default.nix
index 65a526b88af4..312fd8df908a 100644
--- a/pkgs/applications/networking/irc/communi/default.nix
+++ b/pkgs/applications/networking/irc/communi/default.nix
@@ -29,6 +29,8 @@ stdenv.mkDerivation rec {
 
   postInstall = ''
     wrapQtProgram "$out/bin/communi"
+    substituteInPlace "$out/share/applications/communi.desktop" \
+      --replace "/usr/bin" "$out/bin"
   '';
 
   meta = with stdenv.lib; {

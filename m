From: "JuanQ" <87898162+juanqp07@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/14] nori: support v-prefixed release tags in updater
Date: Mon, 09 Nov 2026 19:16:58 +0000
Message-ID: <585652.patch.fc576ee416e3@nixpkgs.nixlore.dev>
In-Reply-To: <585652@nixpkgs.nixlore.dev>
References: <585652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585652/commits/fc576ee416e30a3c9c1ab645c9cec70fb14a5dfb
X-GitHub-Login: juanqp07
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109191658.yrwJdwnTJ7auXnMQ3Y89MNHyfGLB6-Xzjgo44vnayRY@z>

---
 pkgs/by-name/no/nori/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/no/nori/package.nix b/pkgs/by-name/no/nori/package.nix
index 4f60869710a9..64dc99806f55 100644
--- a/pkgs/by-name/no/nori/package.nix
+++ b/pkgs/by-name/no/nori/package.nix
@@ -31,7 +31,9 @@ appimageTools.wrapType2 (finalAttrs: {
       "$out/share/icons/hicolor/512x512/apps/nori.png"
   '';
 
-  passthru.updateScript = nix-update-script { };
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version-regex=v([\\d.]+)" ];
+  };
 
   meta = {
     maintainers = with lib.maintainers; [ juanqp07 ];

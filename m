From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] weechatScripts.weechat-autosort: simplify install
Date: Sat, 08 Dec 2018 13:59:57 +0000
Message-ID: <51729.patch.d3836eaa0dba@nixpkgs.nixlore.dev>
In-Reply-To: <51729@nixpkgs.nixlore.dev>
References: <51729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51729/commits/d3836eaa0dba6582b8717bb1c280728f0bc4538c
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../irc/weechat/scripts/weechat-autosort/default.nix           | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix b/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
index 7a6810f77331..95ae71cc70c3 100644
--- a/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
+++ b/pkgs/applications/networking/irc/weechat/scripts/weechat-autosort/default.nix
@@ -13,8 +13,7 @@ stdenv.mkDerivation rec {
 
   passthru.scripts = [ "autosort.py" ];
   installPhase = ''
-    mkdir -p $out/share
-    cp autosort.py $out/share
+    install -D autosort.py $out/share/autosort.py
   '';
 
   meta = with stdenv.lib; {

From: "Lucio Delelis" <ldelelis@est.frba.utn.edu.ar>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tmuxPlugins.sysstat: init at 2017-12-12
Date: Sat, 14 Sep 2019 23:05:08 +0000
Message-ID: <68825.patch.50569d27278b@nixpkgs.nixlore.dev>
In-Reply-To: <68825@nixpkgs.nixlore.dev>
References: <68825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68825/commits/50569d27278b05b2e5cd309cd37a0bd2e8863da4
X-GitHub-Login: ldelelis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/tmux-plugins/default.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/misc/tmux-plugins/default.nix b/pkgs/misc/tmux-plugins/default.nix
index 8d885cbf5169..0fa80322d7ba 100644
--- a/pkgs/misc/tmux-plugins/default.nix
+++ b/pkgs/misc/tmux-plugins/default.nix
@@ -225,6 +225,16 @@ in rec {
     };
   };
 
+  sysstat = mkDerivation {
+    pluginName = "sysstat";
+    src = fetchFromGitHub {
+      owner = "samoshkin";
+      repo = "tmux-plugin-sysstat";
+      rev = "29e150f403151f2341f3abcb2b2487a5f011dd23";
+      sha256 = "013mv9p6r2r0ls3p60l8hdad4hm8niv3wr27vgm925gxmibi4hyq";
+    };
+  };
+
   tmux-colors-solarized = mkDerivation {
     pluginName = "tmuxcolors";
     src = fetchFromGitHub {

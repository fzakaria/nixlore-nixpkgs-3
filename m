From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] firejail: export the setuid passthru
Date: Tue, 07 Feb 2017 20:03:16 +0000
Message-ID: <22532.patch.d7a25ab0becc@nixpkgs.nixlore.dev>
In-Reply-To: <22532@nixpkgs.nixlore.dev>
References: <22532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22532/commits/d7a25ab0becc75c324d064612875e94593de0a3b
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/firejail/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/os-specific/linux/firejail/default.nix b/pkgs/os-specific/linux/firejail/default.nix
index 74486843b92b..83e3edbfb0e4 100644
--- a/pkgs/os-specific/linux/firejail/default.nix
+++ b/pkgs/os-specific/linux/firejail/default.nix
@@ -30,6 +30,12 @@ stdenv.mkDerivation {
     sed -e "s@/etc/@$out/etc/@g" -i Makefile
   '';
 
+  passthru = {
+    setuid = [
+      { program = "firejail"; }
+    ]
+  };
+
   meta = {
     inherit (s) version;
     description = ''Namespace-based sandboxing tool for Linux'';

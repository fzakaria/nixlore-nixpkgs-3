From: "Renaud" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] softether_4_29: restrict to x86_64-linux
Date: Wed, 01 May 2019 19:36:30 +0000
Message-ID: <60665.patch.75618f8b1a1a@nixpkgs.nixlore.dev>
In-Reply-To: <60665@nixpkgs.nixlore.dev>
References: <60665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60665/commits/75618f8b1a1aa6de1514f5132f9e9845e0054923
X-GitHub-Login: rick68
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not build on aarch64 because of upstream "-m64" compile flag
---
 pkgs/servers/softether/4.29.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/softether/4.29.nix b/pkgs/servers/softether/4.29.nix
index 171491ee6c20..e26e8f057b6d 100644
--- a/pkgs/servers/softether/4.29.nix
+++ b/pkgs/servers/softether/4.29.nix
@@ -33,6 +33,6 @@ stdenv.mkDerivation rec {
     homepage = https://www.softether.org/;
     license = licenses.asl20;
     maintainers = [ maintainers.rick68 ];
-    platforms = filter (p: p != "aarch64-linux") platforms.linux;
+    platforms = [ "x86_64-linux" ];
   };
 }

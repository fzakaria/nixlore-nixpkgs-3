From: "Oleksii Filonenko" <brightone@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] polybar: change platforms from unix to linux
Date: Mon, 11 Nov 2019 12:19:40 +0000
Message-ID: <73218.patch.420142b03c5b@nixpkgs.nixlore.dev>
In-Reply-To: <73218@nixpkgs.nixlore.dev>
References: <73218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73218/commits/420142b03c5bc8d12db8d476109b820229835747
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alsa-lib doesn't build on darwin.
---
 pkgs/applications/misc/polybar/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/polybar/default.nix b/pkgs/applications/misc/polybar/default.nix
index 25d533544fdc..fcc6ead550a8 100644
--- a/pkgs/applications/misc/polybar/default.nix
+++ b/pkgs/applications/misc/polybar/default.nix
@@ -47,7 +47,7 @@ in stdenv.mkDerivation rec {
       '';
       license = licenses.mit;
       maintainers = with maintainers; [ afldcr filalex77 ];
-      platforms = platforms.unix;
+      platforms = platforms.linux;
     };
 
     buildInputs = [

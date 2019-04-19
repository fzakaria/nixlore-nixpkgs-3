From: "Phil Denhoff" <phil@denhoff.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] insomnia: Fix .desktop to link to Nix bin
Date: Fri, 19 Apr 2019 05:46:32 +0000
Message-ID: <59870.patch.f54df88303f2@nixpkgs.nixlore.dev>
In-Reply-To: <59870@nixpkgs.nixlore.dev>
References: <59870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59870/commits/f54df88303f28ecb71600b4314120c50e5c9e3a5
X-GitHub-Login: phildenhoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/insomnia/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/web/insomnia/default.nix b/pkgs/development/web/insomnia/default.nix
index fe47880f0cbe..e941f08c39ce 100644
--- a/pkgs/development/web/insomnia/default.nix
+++ b/pkgs/development/web/insomnia/default.nix
@@ -76,6 +76,7 @@ in stdenv.mkDerivation rec {
     mv $out/share/insomnia/*.so $out/lib/
 
     ln -s $out/share/insomnia/insomnia $out/bin/insomnia
+    sed -i 's|\/opt\/Insomnia|'$out'/bin|g' $out/share/applications/insomnia.desktop
   '';
 
   preFixup = ''

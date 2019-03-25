From: "Se De" <Sede7473@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/9] Apply suggestion from review
Date: Mon, 25 Mar 2019 20:17:37 +0000
Message-ID: <58289.patch.c037912bd50c@nixpkgs.nixlore.dev>
In-Reply-To: <58289@nixpkgs.nixlore.dev>
References: <58289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58289/commits/c037912bd50c588e098c79658af51c4679c3b053
X-GitHub-Login: SomeDer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/colorls/default.nix | 14 +-------------
 1 file changed, 1 insertion(+), 13 deletions(-)

diff --git a/pkgs/tools/misc/colorls/default.nix b/pkgs/tools/misc/colorls/default.nix
index cf6972c64a3a..f0429a270235 100644
--- a/pkgs/tools/misc/colorls/default.nix
+++ b/pkgs/tools/misc/colorls/default.nix
@@ -35,12 +35,6 @@ let
     version = "3.0.0";
     source.sha256 = "13ce4ffc3c94fb7a842117ecabdcdc5ff7fa27bec15ea44137b9f9abe575622d";
   };
-
-  nerdFont = fetchurl {
-    name = "nerd-font-complete";
-    url = https://github.com/ryanoasis/nerd-fonts/raw/master/patched-fonts/SourceCodePro/Regular/complete/Sauce%20Code%20Pro%20Nerd%20Font%20Complete.ttf;
-    sha256 = "0sv3by8gqymrsvipfddrmlhi8zirqb14y9x63wrqks6mvg7jjgl9";
-  };
 in
 
 buildRubyGem {
@@ -48,16 +42,10 @@ buildRubyGem {
   name = "${gemName}-${version}";
   source.sha256 = "ac553738fc05778a6683cd66ca533a879e521f8a3673e3fa2c0c9b5c40572194";
   buildInputs = [ clocale filesize manpages rainbow ];
-  postInstall = ''
-    mkdir -p $out/share/fonts
-    cp ${nerdFont} "$out/share/fonts/"
-    printf '\033[0;31m' # red
-    echo "You may need to run fc-cache -r and/or open a new terminal for fonts to work"
-    printf '\033[0m' # no color
-  '';
 
   meta = with stdenv.lib; {
     description = "A Ruby gem that colorizes the ls output with color and icons";
+    longDescription = "Note that you may need to install some fonts - see homepage for details.";
     homepage = https://github.com/athityakumar/colorls;
     license = licenses.mit;
     maintainers = with maintainers; [ SomeDer ];

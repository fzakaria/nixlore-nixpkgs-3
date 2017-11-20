From: "Nick Novitski" <code@nicknovitski.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] silver-searcher: move bash completion to etc/bash-completion.d/
Date: Mon, 20 Nov 2017 00:40:15 +0000
Message-ID: <31842.patch.df08fbdf6920@nixpkgs.nixlore.dev>
In-Reply-To: <31842@nixpkgs.nixlore.dev>
References: <31842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31842/commits/df08fbdf69201e37be45d24cff08aea7b397c026
X-GitHub-Login: nicknovitski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/text/silver-searcher/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/tools/text/silver-searcher/default.nix b/pkgs/tools/text/silver-searcher/default.nix
index 156a8bd8f646..51f78cd0d53d 100644
--- a/pkgs/tools/text/silver-searcher/default.nix
+++ b/pkgs/tools/text/silver-searcher/default.nix
@@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [ autoreconfHook pkgconfig ];
   buildInputs = [ pcre zlib lzma ];
 
+  postInstall = ''
+    mkdir -p $out/etc/bash_completion.d
+    mv $out/share/the_silver_searcher/completions/ag.bashcomp.sh $out/etc/bash_completion.d
+    rm -r $out/share/the_silver_searcher
+  '';
+
   meta = with stdenv.lib; {
     homepage = https://github.com/ggreer/the_silver_searcher/;
     description = "A code-searching tool similar to ack, but faster";

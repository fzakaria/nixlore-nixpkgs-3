From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] haxor-news: Allow access to haxor-news binary
Date: Wed, 21 Feb 2018 14:00:14 +0000
Message-ID: <35274.patch.ed9079b12830@nixpkgs.nixlore.dev>
In-Reply-To: <35274@nixpkgs.nixlore.dev>
References: <35274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35274/commits/ed9079b128300477e7d2fc9d2fb68edc8aa9e769
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/haxor-news/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/haxor-news/default.nix b/pkgs/applications/misc/haxor-news/default.nix
index f612254aabef..076520212aea 100644
--- a/pkgs/applications/misc/haxor-news/default.nix
+++ b/pkgs/applications/misc/haxor-news/default.nix
@@ -23,7 +23,7 @@ buildPythonApplication rec {
   checkInputs = [ mock pexpect ];
 
   checkPhase = ''
-    ${python.interpreter} -m unittest discover -s tests -v
+    PATH=$out/bin:$PATH ${python.interpreter} -m unittest discover -s tests -v
   '';
 
   meta = with stdenv.lib; {

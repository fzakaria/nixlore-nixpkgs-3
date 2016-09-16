From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] bash: 4.3 -> 4.4
Date: Fri, 16 Sep 2016 20:11:39 +0000
Message-ID: <18676.patch.4a674282e525@nixpkgs.nixlore.dev>
In-Reply-To: <18676@nixpkgs.nixlore.dev>
References: <18676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18676/commits/4a674282e525886cc2bb0b17d3df76f9c5694e18
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/bash/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/shells/bash/default.nix b/pkgs/shells/bash/default.nix
index c6868eedba6c..b7c65b9e64b4 100644
--- a/pkgs/shells/bash/default.nix
+++ b/pkgs/shells/bash/default.nix
@@ -4,11 +4,11 @@ assert interactive -> readline != null;
 assert stdenv.isDarwin -> binutils != null;
 
 let
-  version = "4.3";
+  version = "4.4";
   realName = "bash-${version}";
-  shortName = "bash43";
+  shortName = "bash44";
   baseConfigureFlags = if interactive then "--with-installed-readline" else "--disable-readline";
-  sha256 = "1m14s1f61mf6bijfibcjm9y6pkyvz6gibyl8p4hxq90fisi8gimg";
+  sha256 = "1jyz6snd63xjn6skk7za6psgidsd53k05cr3lksqybi0q6936syq";
 
   inherit (stdenv.lib) optional optionalString;
 in

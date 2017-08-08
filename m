From: "nonsequitur" <cornelius.mika@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ruby docs: simplify example
Date: Tue, 08 Aug 2017 10:53:12 +0000
Message-ID: <28039.patch.460a48536840@nixpkgs.nixlore.dev>
In-Reply-To: <28039@nixpkgs.nixlore.dev>
References: <28039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28039/commits/460a4853684036700e8fe8e8626835ab79e5d61e
X-GitHub-Login: nonsequitur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 'phases' attribute is unneeded and misleading
---
 doc/languages-frameworks/ruby.xml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/doc/languages-frameworks/ruby.xml b/doc/languages-frameworks/ruby.xml
index 89b7a8986c3c..647a30481e3e 100644
--- a/doc/languages-frameworks/ruby.xml
+++ b/doc/languages-frameworks/ruby.xml
@@ -111,7 +111,6 @@ the needed dependencies. For example, to make a derivation
 in stdenv.mkDerivation {
   name = "my-script";
   buildInputs = [ env.wrappedRuby ];
-  phases = [ "installPhase" "fixupPhase" ];
   script = ./my-script.rb;
   buildCommand = ''
     install -D -m755 $script $out/bin/my-script

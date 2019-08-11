From: "Jai Flack" <jaiflack@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] hunspell-dicts: add support for Australian dictionary
Date: Sun, 11 Aug 2019 06:44:02 +0000
Message-ID: <66462.patch.a89621f2c9b4@nixpkgs.nixlore.dev>
In-Reply-To: <66462@nixpkgs.nixlore.dev>
References: <66462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66462/commits/a89621f2c9b442e87b71e20514a1e92f04acb8fd
X-GitHub-Login: Provessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using the SCOWL dictionaries (same as en_US and en_CA)
---
 pkgs/development/libraries/hunspell/dictionaries.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/development/libraries/hunspell/dictionaries.nix b/pkgs/development/libraries/hunspell/dictionaries.nix
index b8de133f5025..b583b7cfe141 100644
--- a/pkgs/development/libraries/hunspell/dictionaries.nix
+++ b/pkgs/development/libraries/hunspell/dictionaries.nix
@@ -310,6 +310,16 @@ in {
     };
   };
 
+  en-au = mkDictFromWordlist {
+    shortName = "en-au";
+    shortDescription = "English (Australia)";
+    dictFileName = "en_AU";
+    src = fetchurl {
+      url = mirror://sourceforge/wordlist/speller/2018.04.16/hunspell-en_AU-2018.04.16.zip;
+      sha256 = "1kp06npl1kd05mm9r52cg2iwc13x02zwqgpibdw15b6x43agg6f5";
+    };
+  };
+
   en-gb-ise = mkDictFromWordlist {
     shortName = "en-gb-ise";
     shortDescription = "English (United Kingdom, 'ise' ending)";

From: "John Boehr" <john@johnboehr.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxslt: make ID generation deterministic
Date: Tue, 14 May 2019 00:22:12 +0000
Message-ID: <61478.patch.b7b313d4fd93@nixpkgs.nixlore.dev>
In-Reply-To: <61478@nixpkgs.nixlore.dev>
References: <61478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61478/commits/b7b313d4fd935a8681f45b99468a1be0d8c97e8a
X-GitHub-Login: jbboehr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ID generation in docbook HTML is non-deterministic [0]. This commit
pulls in a patch from Debian's libxslt_1.1.32-2.debian.tar.xz
Also refer to the relevant bugs filed in GNOME [1] and Debian [2].

[0]: https://r13y.com/diff/31b703000e1c2d5a8ef2ef416a450f6e5505baa62ab9d0434fd4d359979562c3-cb7fa3904384d7606b65c421aeb1ab34f97991356c4099571b067586450c0e91.html
[1]: https://bugzilla.gnome.org/show_bug.cgi?id=751621
[2]: https://bugs.debian.org/823857
---
 pkgs/development/libraries/libxslt/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/libraries/libxslt/default.nix b/pkgs/development/libraries/libxslt/default.nix
index 41633d91f3bd..9cc413cae778 100644
--- a/pkgs/development/libraries/libxslt/default.nix
+++ b/pkgs/development/libraries/libxslt/default.nix
@@ -24,6 +24,11 @@ stdenv.mkDerivation rec {
       url = "https://gitlab.gnome.org/GNOME/libxslt/commit/e03553605b45c88f0b4b2980adfbbb8f6fca2fd6.patch";
       sha256 = "0pkpb4837km15zgg6h57bncp66d5lwrlvkr73h0lanywq7zrwhj8";
     })
+    (fetchpatch {
+      name = "0004-Make-generate-id-deterministic.patch";
+      url = "https://salsa.debian.org/xml-sgml-team/libxslt/raw/4318e384be3a4304e5b3c1a73abacaefa54fa3a3/debian/patches/0004-Make-generate-id-deterministic.patch";
+      sha256 = "1abzglnm95ldbpnycirhdb1fcb11wc5lkfvma2f31z4572h6438f";
+    })
   ];
 
   outputs = [ "bin" "dev" "out" "man" "doc" ] ++ stdenv.lib.optional pythonSupport "py";

From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lbdb: fix build for 0.48.1
Date: Tue, 21 May 2019 14:20:25 +0000
Message-ID: <61795.rc286050879@nixpkgs.nixlore.dev>
In-Reply-To: <61795.patch.ffbea964ad8e@nixpkgs.nixlore.dev>
References: <61795@nixpkgs.nixlore.dev> <61795.patch.ffbea964ad8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61795#discussion_r286050879
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lbdb/default.nix b/pkgs/tools/misc/lbdb/default.nix
> @@ -7,15 +7,17 @@
> [...]
> -  src = fetchurl {
> -    url = "http://www.spinnaker.de/lbdb/download/lbdb_${version}.tar.gz";
> -    sha256 = "1gr5l2fr9qbdccga8bhsrpvz6jxigvfkdxrln9wyf2xpps5cdjxh";
> +  src = fetchFromGitHub {
> +		owner = "bfortz";
> +		repo = "lbdb";
> +		rev = "${version}";
> +    sha256 = "1ldh82pzm4677wyxxqi18l8m1cm3n5sbllscx4pjnjwza8hg9g4m";

please fetch only the corresponding patch:
```diff
diff --git c/pkgs/tools/misc/lbdb/default.nix i/pkgs/tools/misc/lbdb/default.nix
index a00da33d8c9..c915f56904a 100644
--- c/pkgs/tools/misc/lbdb/default.nix
+++ i/pkgs/tools/misc/lbdb/default.nix
@@ -32,7 +32,14 @@ stdenv.mkDerivation {
     ++ optional   (khard != null) "--with-khard"
     ++ optional      (mu != null) "--with-mu";
 
-  patches = [ ./add-methods-to-rc.patch ];
+  patches = [ ./add-methods-to-rc.patch
+    # fix undefined exec_prefix. Remove with the next release
+    (fetchpatch {
+      url = "https://github.com/RolandRosenfeld/lbdb/commit/60b7bae255011f59212d96adfbded459d6a27129.patch";
+      sha256 = "129zg086glmlalrg395jq8ljcp787dl3rxjf9v7apsd8mqfdkl2v";
+      excludes = [ "debian/changelog" ];
+    })
+  ];
   postFixup = "wrapProgram $out/lib/mutt_ldap_query --prefix PERL5LIB : "
     + "${AuthenSASL}/${perl.libPrefix}"
     + ":${ConvertASN1}/${perl.libPrefix}"
```
and the commit message should be `lbdb: fix build`. Besides that, LGTM

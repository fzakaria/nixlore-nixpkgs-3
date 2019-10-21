From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcutl fails to evaluate
Date: Mon, 21 Oct 2019 16:00:33 +0000
Message-ID: <71544.c544583136@nixpkgs.nixlore.dev>
In-Reply-To: <71544@nixpkgs.nixlore.dev>
References: <71544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71544#issuecomment-544583136
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be the asterisk character, I'm not sure why only fails on darwin though
```diff
diff --git i/pkgs/development/libraries/libcutl/default.nix w/pkgs/development/libraries/libcutl/default.nix
index 9abd3b7ccc1..b13805aa37a 100644
--- i/pkgs/development/libraries/libcutl/default.nix
+++ w/pkgs/development/libraries/libcutl/default.nix
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
     license = licenses.mit;
   };
 
-  majmin = builtins.head ( builtins.match "([[:digit:]]\.[[:digit:]]*+)\.*" "${version}" );
+  majmin = builtins.head ( builtins.match "([[:digit:]]\.[[:digit:]]+)\.*" "${version}" );
   src = fetchurl {
     url = "https://codesynthesis.com/download/${pname}/${majmin}/${pname}-${version}.tar.bz2";
     sha256 = "070j2x02m4gm1fn7gnymrkbdxflgzxwl7m96aryv8wp3f3366l8j";
```

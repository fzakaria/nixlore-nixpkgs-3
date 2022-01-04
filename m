From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox missing Narrate feature
Date: Tue, 04 Jan 2022 12:24:02 +0000
Message-ID: <78880.c1004764249@nixpkgs.nixlore.dev>
In-Reply-To: <78880@nixpkgs.nixlore.dev>
References: <78880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78880#issuecomment-1004764249
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But I can confirm this patch fixes the Narrate feature:

```patch
--- a/pkgs/development/libraries/speechd/default.nix
+++ b/pkgs/development/libraries/speechd/default.nix
@@ -107,8 +107,10 @@ in stdenv.mkDerivation rec {
     # ++ optional withIvona "--with-ivona"
   ;
 
+  NIX_CFLAGS_COMPILE = "-DLIBSPEECHD_DEBUG=1";
+
   postPatch = ''
-    substituteInPlace config/speechd.conf --replace "DefaultModule espeak" "DefaultModule ${selectedDefaultModule}"
+    substituteInPlace config/speechd.conf --replace "DefaultModule espeak-ng" "DefaultModule ${selectedDefaultModule}"
     substituteInPlace src/modules/pico.c --replace "/usr/share/pico/lang" "${svox}/share/pico/lang"
   ''; 
```

And I do have a very long list of languages on http://mdn.github.io/web-speech-api/speak-easy-synthesis/.

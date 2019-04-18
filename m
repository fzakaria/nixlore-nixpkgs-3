From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sndio init and add support
Date: Thu, 18 Apr 2019 05:12:10 +0000
Message-ID: <59652.c484358329@nixpkgs.nixlore.dev>
In-Reply-To: <59652@nixpkgs.nixlore.dev>
References: <59652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59652#issuecomment-484358329
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please apply the following, else the contents of the outputs is incorrect.

```diff
diff --git a/pkgs/servers/sndio/default.nix b/pkgs/servers/sndio/default.nix
index aaaaaaaaaaa..bbbbbbbbbbb 100644
--- a/pkgs/servers/sndio/default.nix
+++ b/pkgs/servers/sndio/default.nix
@@ -11,11 +11,17 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ alsaLib ];
 
-  outputs = [ "bin" "dev" "out" ];
+  outputs = [ "out" "dev" "man" ];
   setOutputFlags = false;
 
+  postInstall = ''
+    moveToOutput lib $dev
+    moveToOutput include $dev
+    moveToOutput share/man $man
+  '';
+
   meta = with stdenv.lib; {
-    description = "A small sound server and an audio and MIDI framework, originally part of the OpenBSD project.";
+    description = "A small sound server and an audio and MIDI framework, originally part of the OpenBSD project";
     homepage    = http://www.sndio.org/;
     license     = licenses.isc;
     maintainers = with maintainers; [ ajs124 ];
```

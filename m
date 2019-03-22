From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add the Janet programming language.
Date: Fri, 22 Mar 2019 20:37:41 +0000
Message-ID: <57549.r217961810@nixpkgs.nixlore.dev>
In-Reply-To: <57549@nixpkgs.nixlore.dev>
References: <57549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57549#pullrequestreview-217961810
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
diff --git a/pkgs/development/interpreters/janet/default.nix b/pkgs/development/interpreters/janet/default.nix
--- a/pkgs/development/interpreters/janet/default.nix
+++ b/pkgs/development/interpreters/janet/default.nix
@@ -1,4 +1,5 @@
 { stdenv, fetchFromGitHub }:
+
 stdenv.mkDerivation rec {
   name = "janet-${version}";

@@ -11,18 +12,10 @@ stdenv.mkDerivation rec {
     sha256 = "1590f1fxb6qfhf1vp2xhbvdn2jfrgipn5572cckk1ma7f13jnkpy";
   };

-  buildInputs = [ ];
-
   JANET_BUILD=''\"v${version}\"'';
+  PREFIX = placeholder "out";

-  buildPhase = ''
-    PREFIX="$out" make
-  '';
-
-  installPhase = ''
-    mkdir "$out"
-    PREFIX="$out" make install
-  '';
+  doCheck = true;

   meta = with stdenv.lib; {
     description = "Janet programming language";
```

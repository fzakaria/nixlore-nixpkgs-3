From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: generalize beam related interpreters and packages
Date: Tue, 16 Aug 2016 05:19:10 +0000
Message-ID: <17240.c240003544@nixpkgs.nixlore.dev>
In-Reply-To: <17240@nixpkgs.nixlore.dev>
References: <17240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17240#issuecomment-240003544
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm finally testing this (on macOS 10.11.6) and can't seem to get 19 to build.

I've got a build from the master branch (I think it was my PR) but now I've discovered some sort of openssl/crypto version mismatch even there.

I'm trying 18.3.4.3 now with the following patch.
``` diff
diff --git a/pkgs/development/interpreters/erlang/R18.nix b/pkgs/development/interpreters/erlang/R18.nix
index c917331..364b638 100644
--- a/pkgs/development/interpreters/erlang/R18.nix
+++ b/pkgs/development/interpreters/erlang/R18.nix
@@ -12,8 +12,8 @@ let
   };

 in mkDerivation {
-  version = "18.3.4";
-  sha256 = "1f8nhybzsdmjvkmkzpjj3wj9jzx8mihlvi6gfp47fxkalansz39h";
+  version = "18.3.4.3";
+  sha256 = "13iadypni5408mgq4jd0pmgz85asmy4ql1cc8l8hbc0xv7y5vx8z";

   patches = [
     rmAndPwdPatch
```
``` fish
nix-env -f /path/to/nixpkg -iA beam.packages.erlangR18.erlang
```
**Update**: 18.3.4.3 works fine.

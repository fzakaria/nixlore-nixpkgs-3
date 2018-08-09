From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mruby: init at 1.4.1
Date: Thu, 09 Aug 2018 23:23:14 +0000
Message-ID: <44840.c411928586@nixpkgs.nixlore.dev>
In-Reply-To: <44840@nixpkgs.nixlore.dev>
References: <44840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44840#issuecomment-411928586
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! Thanks for your contribution.

I personally was interested in the past into looking at `mruby`. Looks like you had more free time than me.

Looked at the Linux building issue and [fixed it in my branch here](https://github.com/NixOS/nixpkgs/compare/b132491921e74eabde1a9597fafbaaf34199dff3...samueldr:PR44840). This also adds the tests, disabling a test that fails on Linux.

Feel free to rebase/squash into your commits. If you ever intend to not maintain the package, you can ping me in a PR removing yourself from maintaining it.

If you feel fine with the changes, I can also push this directly to your branch, which will trigger a new build, and then merge if everything's fine. Just ask.

For the record, if one needs to trace the build:

```diff
diff --git a/pkgs/development/compilers/mruby/default.nix b/pkgs/development/compilers/mruby/default.nix
index b7213671f76..e68547151b1 100644
--- a/pkgs/development/compilers/mruby/default.nix
+++ b/pkgs/development/compilers/mruby/default.nix
@@ -23,6 +23,11 @@ stdenv.mkDerivation rec {
     unset LD
   '';
 
+  # To get a verbose build, directly use `minirake` instead of `make`.
+  buildPhase = ''
+    ruby ./minirake --trace
+  '';
+
   installPhase = ''
     mkdir $out
     cp -R build/host/{bin,lib} $out

```

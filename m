From: "4z3" <4z3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass-otp: 1.0.0 -> 1.1.0
Date: Tue, 10 Apr 2018 11:48:52 +0000
Message-ID: <36308.c380070642@nixpkgs.nixlore.dev>
In-Reply-To: <36308@nixpkgs.nixlore.dev>
References: <36308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36308#issuecomment-380070642
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How is this extension supposed to work?

https://github.com/tadfisher/pass-otp says
```nix
{
  environment.systemPackages = [ pkgs.pass-otp ];
}
```

But just adding that line doesn't work (for me) because that won't make the `pass` executable available. If I add both, `pass` and `pass-otp` to `environment.systemPackages`, then `pass` won't find the extension (because it's not installed in pass's `SYSTEM_EXTENSION_DIR`, i.e. `${pkgs.pass}/lib/password-store/extensions`.

Maybe `pass-otp` should be somehow integrated into `pass` like `import`, `update`, and `tomb` are in https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/security/pass/default.nix. I did it with following hack to achieve that:

```diff
--- a/pkgs/tools/security/pass-otp/default.nix
+++ b/pkgs/tools/security/pass-otp/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, pass, fetchFromGitHub, oathToolkit }:
+{ stdenv, fetchFromGitHub, oathToolkit }:
 stdenv.mkDerivation rec {
   name = "pass-otp-${version}";
   version = "1.1.0";
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
     sha256 = "1cgj4zc8fq88n3h6c0vkv9i5al785mdprpgpbv5m22dz9p1wqvbb";
   };
 
-  buildInputs = [ pass oathToolkit ];
+  buildInputs = [ oathToolkit ];
 
   patchPhase = ''
     sed -i -e 's|OATH=\$(which oathtool)|OATH=${oathToolkit}/bin/oathtool|' otp.bash
diff --git a/tv/5pkgs/simple/pass/default.nix b/tv/5pkgs/simple/pass/default.nix
index ad2afa8e..3b692808 100644
--- a/pkgs/tools/security/pass/default.nix
+++ b/pkgs/tools/security/pass/default.nix
@@ -2,6 +2,8 @@
 , coreutils, gnused, getopt, git, tree, gnupg, which, procps, qrencode
 , makeWrapper
 
+, pass-otp
+
 , xclip ? null, xdotool ? null, dmenu ? null
 , x11Support ? !stdenv.isDarwin
 , tombPluginSupport ? false, tomb
@@ -56,6 +58,14 @@ in stdenv.mkDerivation rec {
       popd
     '') plugins)}
 
+    ln -s \
+        ${pass-otp}/lib/password-store/extensions/otp.bash \
+        $out/lib/password-store/extensions/
+
+    ln -s \
+        ${pass-otp}/share/man/man1/pass-otp.1.gz \
+        $out/share/man/man1/
+
     # Install Emacs Mode. NOTE: We can't install the necessary
     # dependencies (s.el and f.el) here. The user has to do this
     # himself.
```

Alternatively `PASSWORD_STORE_EXTENSIONS_DIR` could be used.

(This question should probably be an issue at https://github.com/tadfisher/pass-otp, but then the above diff wouldn't make sense.)

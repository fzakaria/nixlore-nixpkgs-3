From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zathura doesn't build if synctexSupport is set
Date: Tue, 30 Jul 2019 22:38:41 +0000
Message-ID: <65553.c516622215@nixpkgs.nixlore.dev>
In-Reply-To: <65553@nixpkgs.nixlore.dev>
References: <65553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65553#issuecomment-516622215
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The build indeed fails with `synctexSupport = true`.
I don't have time to open a PR now but the fix is pretty easy:
```
diff --git a/pkgs/applications/misc/zathura/core/default.nix b/pkgs/applications/misc/zathura/core/default.nix
index af72e0a8d9a..fbcbcaf249f 100644
--- a/pkgs/applications/misc/zathura/core/default.nix
+++ b/pkgs/applications/misc/zathura/core/default.nix
@@ -29,7 +29,8 @@ stdenv.mkDerivation rec {
     # "-Dseccomp=enabled"
     "-Dmanpages=enabled"
     "-Dconvert-icon=enabled"
-  ] ++ optional synctexSupport "-Dsynctex=enabled";
+    (if synctexSupport then "-Dsynctex=enabled" else "-Dsynctex=disabled")
+  ];
 
   nativeBuildInputs = [
     meson ninja pkgconfig desktop-file-utils python3.pkgs.sphinx

```
@rembo10 can you reopen the issue?

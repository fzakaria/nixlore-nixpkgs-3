From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libffi: Does not build on OSX 10.7.5
Date: Tue, 03 Sep 2013 19:36:19 +0000
Message-ID: <907.c23740517@nixpkgs.nixlore.dev>
In-Reply-To: <907@nixpkgs.nixlore.dev>
References: <907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/907#issuecomment-23740517
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would you try if the following patch solves this problem? It should make the resulting binaries portable, at least...

``` diff
diff --git a/pkgs/development/libraries/libffi/default.nix b/pkgs/development/libraries/libffi/default.nix
index 27c3e9f..3e71663 100644
--- a/pkgs/development/libraries/libffi/default.nix
+++ b/pkgs/development/libraries/libffi/default.nix
@@ -8,6 +8,9 @@ stdenv.mkDerivation (rec {
     sha256 = "077ibkf84bvcd6rw1m6jb107br63i2pp301rkmsbgg6300adxp8x";
   };

+  # no detection of -march= or -mtune=
+  configureFlags = [ "--enable-portable-binary" "--with-gcc-arch=generic" ];
+
   doCheck = true;

   postInstall =
```

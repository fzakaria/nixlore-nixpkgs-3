From: "callahad" <callahad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade digikam: 6.2.0 -> 6.4.0
Date: Sat, 08 Aug 2020 21:33:31 +0000
Message-ID: <77581.c670976106@nixpkgs.nixlore.dev>
In-Reply-To: <77581@nixpkgs.nixlore.dev>
References: <77581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77581#issuecomment-670976106
X-GitHub-Login: callahad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks similar to the clang problem fixed in #33953

Taking the same approach with exiv2 yields the following patch to its `postInstall` script:

```patch
diff --git a/pkgs/development/libraries/exiv2/default.nix b/pkgs/development/libraries/exiv2/default.nix
index 8a6dfd1983e..c22802f563d 100644
--- a/pkgs/development/libraries/exiv2/default.nix
+++ b/pkgs/development/libraries/exiv2/default.nix
@@ -106,6 +106,10 @@ stdenv.mkDerivation rec {
       rm *
       mv .exiv2 exiv2
     )
+
+    # Ensure libs can be found
+    substituteInPlace $out/lib/cmake/exiv2/exiv2Config-release.cmake \
+          --replace "\''${_IMPORT_PREFIX}/lib/libexiv2" "$out/lib/libexiv2"
   '';
 
   enableParallelBuilding = true;
```

After the above patch, digiKam *is* able to find exiv2... now to wait and see if it actually builds successfully... :)

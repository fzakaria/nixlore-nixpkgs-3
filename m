From: "d-goldin" <d-goldin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nc` doesnt' find system certificate store anymore
Date: Sun, 08 Sep 2019 20:12:57 +0000
Message-ID: <68286.c529237317@nixpkgs.nixlore.dev>
In-Reply-To: <68286@nixpkgs.nixlore.dev>
References: <68286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68286#issuecomment-529237317
X-GitHub-Login: d-goldin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, a rather quick and dirty patch that seems to work is:

```
diff --git a/pkgs/development/libraries/libressl/default.nix b/pkgs/development/libraries/libressl/default.nix
index 71b8d2bb20e..89e24edf5dc 100644
--- a/pkgs/development/libraries/libressl/default.nix
+++ b/pkgs/development/libraries/libressl/default.nix
@@ -28,6 +28,9 @@ let
     # Fortunately LibreSSL provides a CMake build as well, so opt for CMake by
     # removing ./configure pre-config.
     preConfigure = ''
+      # Since 2.9.x the default location can't be configured from the build using
+      # DEFAULT_CA_FILE anymore, instead we have to patch the default value.
+      sed -i "s|\"/etc/ssl/cert.pem\"|\"$out/etc/ssl/cert.pem\"|" ./tls/tls_config.c;
       rm configure
     '';
 ```

That of course is not overly clean and due to the structure of the file, one would have to make sure that it only applies to known versions instead of just the generic derivation.

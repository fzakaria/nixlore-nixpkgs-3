From: "ip1981" <ip1981@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: PHP fails to build on Debian
Date: Thu, 17 Nov 2016 13:27:08 +0000
Message-ID: <20491.c261245845@nixpkgs.nixlore.dev>
In-Reply-To: <20491@nixpkgs.nixlore.dev>
References: <20491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20491#issuecomment-261245845
X-GitHub-Login: ip1981
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok? This also helps PHP forget host `sendmail` and probably other stuff.

``` diff
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index 541c43c..638df04 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -269,8 +269,11 @@ let
             --replace '@PHP_LDFLAGS@' ""
         done

+        substituteInPlace ./configure \
+          --replace '/usr' '/you/dont/fool/me'
+
         [[ -z "$libxml2" ]] || export PATH=$PATH:$libxml2/bin
-        ./configure --with-config-file-scan-dir=/etc --with-config-file-path=$out/etc --prefix=$out $configureFlags
+        bash ./configure --with-config-file-scan-dir=/etc --with-config-file-path=$out/etc --prefix=$out $configureFlags
       '';

       postInstall = ''
```

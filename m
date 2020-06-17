From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] php72: 7.2.29 -> 7.2.31
Date: Wed, 17 Jun 2020 06:26:46 +0000
Message-ID: <87905.c645178334@nixpkgs.nixlore.dev>
In-Reply-To: <87905@nixpkgs.nixlore.dev>
References: <87905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87905#issuecomment-645178334
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error build plugin php72Extensions.intl.
I have no way to testing build on architecture aarch64-linux and x86_64-darwin.

And need replace `--with-libxml`
```
diff --git a/pkgs/development/interpreters/php/default.nix b/pkgs/development/interpreters/php/default.nix
index b56824c7723..075d6af1bd4 100644
--- a/pkgs/development/interpreters/php/default.nix
+++ b/pkgs/development/interpreters/php/default.nix
@@ -176,7 +176,7 @@ let
             ++ lib.optional (!cgiSupport) "--disable-cgi"
             ++ lib.optional (!cliSupport) "--disable-cli"
             ++ lib.optional fpmSupport    "--enable-fpm"
-            ++ lib.optional pearSupport [ "--with-pear=$(out)/lib/php/pear" "--enable-xml" "--with-libxml" ]
+            ++ lib.optional pearSupport [ "--with-pear=$(out)/lib/php/pear" "--enable-xml" "--with-libxml-dir=${libxml2.dev}" ]
             ++ lib.optional (pearSupport && (lib.versionOlder version "7.4")) "--enable-libxml"
             ++ lib.optional pharSupport   "--enable-phar"
             ++ lib.optional phpdbgSupport "--enable-phpdbg"

```

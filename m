From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ntpd 'adjtime failed: Invalid argument'
Date: Thu, 07 Dec 2017 02:57:27 +0000
Message-ID: <31885.c349847700@nixpkgs.nixlore.dev>
In-Reply-To: <31885@nixpkgs.nixlore.dev>
References: <31885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31885#issuecomment-349847700
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
diff --git a/pkgs/tools/networking/openntpd/default.nix b/pkgs/tools/networking/openntpd/default.nix
index 7e1c257ec4b..a1630db3976 100644
--- a/pkgs/tools/networking/openntpd/default.nix
+++ b/pkgs/tools/networking/openntpd/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
   configureFlags = [
     "--with-privsep-path=${privsepPath}"
     "--with-privsep-user=${privsepUser}"
-    "--sysconfdir=/etc"
+    "--sysconfdir=\${out}/etc"
     "--localstatedir=/var"
     "--with-cacert=/etc/ssl/certs/ca-certificates.crt"
   ];
@@ -23,7 +23,6 @@ stdenv.mkDerivation rec {
   buildInputs = [ libressl ];
 
   installFlags = [
-    "sysconfdir=\${out}/etc"
     "localstatedir=\${TMPDIR}"
   ]
```
seems to fix it

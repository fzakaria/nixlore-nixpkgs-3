From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sslyze: init at 3.0.7
Date: Wed, 27 May 2020 21:49:35 +0000
Message-ID: <89034.rc431462716@nixpkgs.nixlore.dev>
In-Reply-To: <89034.patch.9a243a6cd2e2@nixpkgs.nixlore.dev>
References: <89034@nixpkgs.nixlore.dev> <89034.patch.9a243a6cd2e2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89034#discussion_r431462716
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/nassl/nix-ssl-cert-file.patch b/pkgs/development/python-modules/nassl/nix-ssl-cert-file.patch
> @@ -0,0 +1,14 @@
> [...]
> +--- openssl-1.0.2j-orig/crypto/x509/by_file.c	2016-09-26 11:49:07.000000000 +0200
> ++++ openssl-1.0.2j/crypto/x509/by_file.c	2016-10-13 16:54:31.400288302 +0200
> +@@ -97,7 +97,9 @@
> +     switch (cmd) {
> +     case X509_L_FILE_LOAD:
> +         if (argl == X509_FILETYPE_DEFAULT) {
> +-            file = getenv(X509_get_default_cert_file_env());
> ++            file = getenv("NIX_SSL_CERT_FILE");

I don't think this env var is there by default, at least not in my env
```suggestion
+            file = getenv("NIX_SSL_CERT_FILE");
```

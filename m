From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Upgrade OpenSSL for CVE-2017-3732, CVE-2017-3193
Date: Thu, 02 Nov 2017 19:16:40 +0000
Message-ID: <31147.rc148634076@nixpkgs.nixlore.dev>
In-Reply-To: <31147.patch.e06dbe4f5b51@nixpkgs.nixlore.dev>
References: <31147@nixpkgs.nixlore.dev> <31147.patch.e06dbe4f5b51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31147#discussion_r148634076
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/openssl/nix-ssl-cert-file.patch b/pkgs/development/libraries/openssl/nix-ssl-cert-file.patch
> @@ -5,8 +5,8 @@ diff -ru -x '*~' openssl-1.0.2j-orig/crypto/x509/by_file.c openssl-1.0.2j/crypto
> [...]
>       case X509_L_FILE_LOAD:
>           if (argl == X509_FILETYPE_DEFAULT) {
> --            file = (char *)getenv(X509_get_default_cert_file_env());
> -+            file = (char *)getenv("NIX_SSL_CERT_FILE");
> +-            file = getenv(X509_get_default_cert_file_env());
> ++            file = getenv("NIX_SSL_CERT_FILE");
>  +            if (!file)
>  +                file = (char *)getenv(X509_get_default_cert_file_env());

Given the first one removed the cast, I think we don't need the `(char *)` in the second `getenv` call anymore.

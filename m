From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: add SSL_CERT_FILE
Date: Wed, 17 Oct 2018 14:33:46 +0000
Message-ID: <48317.rc225956241@nixpkgs.nixlore.dev>
In-Reply-To: <48317.rc225868179@nixpkgs.nixlore.dev>
References: <48317@nixpkgs.nixlore.dev> <48317.rc225868179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48317#discussion_r225956241
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/ssl-cert-file.patch b/pkgs/development/libraries/gnutls/ssl-cert-file.patch
> @@ -0,0 +1,36 @@
> [...]
> +index 53eb561d0..6adb960e3 100644
> +--- a/lib/system/certs.c
> ++++ b/lib/system/certs.c
> +@@ -137,6 +137,19 @@ add_system_trust(gnutls_x509_trust_list_t list,
> + 		r += ret;
> + #endif
> +
> ++	char *env = secure_getenv("SSL_CERT_FILE");

https://guix-devel.gnu.narkive.com/aUu3aCUl/patch-gnu-gnutls-configure-location-of-system-wide-trust-store

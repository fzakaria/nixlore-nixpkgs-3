From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git, openssl, curl: Respect $NIX_SSL_CERT_FILE
Date: Tue, 21 Mar 2017 09:05:14 +0000
Message-ID: <24121.rc107102843@nixpkgs.nixlore.dev>
In-Reply-To: <24121.patch.c3c9412c7d65@nixpkgs.nixlore.dev>
References: <24121@nixpkgs.nixlore.dev> <24121.patch.c3c9412c7d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24121#discussion_r107102843
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/ssl-cert-file.patch b/pkgs/applications/version-management/git-and-tools/git/ssl-cert-file.patch
> @@ -1,11 +1,14 @@
> [...]
>   #if LIBCURL_VERSION_NUM >= 0x070908
>   	set_from_env(&ssl_capath, "GIT_SSL_CAPATH");
>   #endif
> -+	set_from_env(&ssl_cainfo, "SSL_CERT_FILE");
> ++	if (getenv("NIX_SSL_CERT_FILE"))
> ++	  set_from_env(&ssl_cainfo, "NIX_SSL_CERT_FILE");
> ++	else
> ++	  set_from_env(&ssl_cainfo, "SSL_CERT_FILE");

This should not appear here. Git does follow SSL_CERT_FILE by default. There is no reason to keep this line if we use NIX_SSL_CERT_FILE. Git uses openssl and without this override, the underlying openssl will look at SSL_CERT_FILE anyway.

tl;dr `set_from_env(&ssl_cainfo, "SSL_CERT_FILE");` should not appear here.

From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git, openssl, curl: Respect $NIX_SSL_CERT_FILE
Date: Tue, 21 Mar 2017 09:11:49 +0000
Message-ID: <24121.rc107104064@nixpkgs.nixlore.dev>
In-Reply-To: <24121.patch.c3c9412c7d65@nixpkgs.nixlore.dev>
References: <24121@nixpkgs.nixlore.dev> <24121.patch.c3c9412c7d65@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24121#discussion_r107104064
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/curl/nix-ssl-cert-file.patch b/pkgs/tools/networking/curl/nix-ssl-cert-file.patch
> @@ -0,0 +1,14 @@
> [...]
> +@@ -269,7 +269,9 @@
> +         capath_from_env = true;
> +       }
> +       else {
> +-        env = curlx_getenv("SSL_CERT_FILE");
> ++        env = curlx_getenv("NIX_SSL_CERT_FILE");
> ++        if(!env)
> ++          env = curlx_getenv("SSL_CERT_FILE");

Same as above, let SSL_CERT_FILE return to its rank of default value if none provided. We now use "NIX_SSL_CERT_FILE" as first priority override.

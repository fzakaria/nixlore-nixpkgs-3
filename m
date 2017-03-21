From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git, openssl, curl: Respect $NIX_SSL_CERT_FILE
Date: Tue, 21 Mar 2017 09:25:55 +0000
Message-ID: <24121.rc107106940@nixpkgs.nixlore.dev>
In-Reply-To: <24121.rc107104064@nixpkgs.nixlore.dev>
References: <24121@nixpkgs.nixlore.dev> <24121.rc107104064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24121#discussion_r107106940
X-GitHub-Login: vcunat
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

I think this is intentional because of Darwin #23605.

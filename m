From: "Azulinho" <Azulinho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python docs: add an example for a virtualenv and pip through nix-shell
Date: Thu, 12 Jan 2017 16:53:04 +0000
Message-ID: <21837.rc95834912@nixpkgs.nixlore.dev>
In-Reply-To: <21837.rc95827579@nixpkgs.nixlore.dev>
References: <21837@nixpkgs.nixlore.dev> <21837.rc95827579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21837#discussion_r95834912
X-GitHub-Login: Azulinho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/python.md b/doc/languages-frameworks/python.md
> @@ -804,6 +804,43 @@ If you want to create a Python environment for development, then the recommended
> [...]
> +    python27Packages.pip
> +    stdenv
> +    zlib ];
> +  src = null;
> +  # When used as `nix-shell --pure`
> +  shellHook = ''
> +  unset http_proxy
> +  export GIT_SSL_CAINFO=/etc/ssl/certs/ca-bundle.crt

my bad, those are actually only relevant to my own setup. pulling them out...
and adding SOURCE_DATE_EPOCH

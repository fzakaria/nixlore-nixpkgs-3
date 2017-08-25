From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Add ModSecurity Connector
Date: Fri, 25 Aug 2017 10:51:44 +0000
Message-ID: <28544.rc135232772@nixpkgs.nixlore.dev>
In-Reply-To: <28544@nixpkgs.nixlore.dev>
References: <28544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28544#discussion_r135232772
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/libmodsecurity/default.nix b/pkgs/tools/security/libmodsecurity/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    "--with-curl=${curl.dev}"
> +    "--with-libxml=${libxml2.dev}"
> +    "--with-pcre=${pcre.dev}"
> +    "--with-yajl=${yajl}"
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = ''

This is more appropriate as a `longDescription`. The `description` should be only a few words at most (so that it renders nicely in a package listing).

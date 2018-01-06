From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apache-httpd: enable brotli support by default
Date: Sat, 06 Jan 2018 18:30:21 +0000
Message-ID: <33481.rc160031910@nixpkgs.nixlore.dev>
In-Reply-To: <33481.rc160030524@nixpkgs.nixlore.dev>
References: <33481@nixpkgs.nixlore.dev> <33481.rc160030524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33481#discussion_r160031910
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -4,13 +4,15 @@
>  , http2Support ? true, nghttp2
>  , ldapSupport ? true, openldap
>  , libxml2Support ? true, libxml2
> +, brotliSupport ? true, brotli ? null

@zimbatm I copied this pattern from the curl default.nix: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/networking/curl/default.nix#L11
I figured being explicit about arguments was a good idea. I'm still learning nix so am open to better patterns, idiom etc.

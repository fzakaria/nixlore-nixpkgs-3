From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] apacheHttpd: add lynx binary path to apachectl
Date: Sun, 14 Oct 2018 00:57:42 +0000
Message-ID: <48249.rc224975978@nixpkgs.nixlore.dev>
In-Reply-To: <48249.rc224921511@nixpkgs.nixlore.dev>
References: <48249@nixpkgs.nixlore.dev> <48249.rc224921511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48249#discussion_r224975978
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-httpd/2.4.nix b/pkgs/servers/http/apache-httpd/2.4.nix
> @@ -38,6 +38,7 @@ stdenv.mkDerivation rec {
>  
>    prePatch = ''
>      sed -i config.layout -e "s|installbuilddir:.*|installbuilddir: $dev/share/build|"
> +    sed -i support/apachectl.in -e 's|@LYNX_PATH@|${lynx}/bin/lynx|'

@Mic92 I've never seen this tool before. Looks useful.

Unfortunately in this case it looks like httpie is not capable of rendering the html:
https://github.com/jakubroztocil/httpie/issues/420

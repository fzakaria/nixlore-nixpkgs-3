From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] offlineimap: add proxy dependency
Date: Thu, 26 Dec 2019 09:32:23 +0000
Message-ID: <76347.rc361413605@nixpkgs.nixlore.dev>
In-Reply-To: <76347.patch.df62a54d0d67@nixpkgs.nixlore.dev>
References: <76347@nixpkgs.nixlore.dev> <76347.patch.df62a54d0d67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76347#discussion_r361413605
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/offlineimap/default.nix b/pkgs/tools/networking/offlineimap/default.nix
> @@ -23,7 +23,10 @@ python2Packages.buildPythonApplication rec {
>    doCheck = false;
>  
>    nativeBuildInputs = [ asciidoc libxml2 libxslt docbook_xsl ];
> -  propagatedBuildInputs = with python2Packages; [ six kerberos rfc6555 ];
> +  propagatedBuildInputs = with python2Packages; [ six kerberos rfc6555 ]
> +                                             ++ (if enableProxy

FYI, it would be better to use `lib.optional` instead of `if` (but I think pysocks should be unconditionally added).

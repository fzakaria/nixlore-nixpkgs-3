From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] LizardFS: 3.11.3 -> 3.12.0, add Berkeley DB support
Date: Thu, 22 Nov 2018 13:54:24 +0000
Message-ID: <50904.rc235733661@nixpkgs.nixlore.dev>
In-Reply-To: <50904.patch.34f2931037c7@nixpkgs.nixlore.dev>
References: <50904@nixpkgs.nixlore.dev> <50904.patch.34f2931037c7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50904#discussion_r235733661
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/lizardfs/default.nix b/pkgs/tools/filesystems/lizardfs/default.nix
> @@ -16,28 +18,44 @@
> [...]
> +    sha256 = "0zk73wmx82ari3m2mv0zx04x1ggsdmwcwn7k6bkl5c0jnxffc4ax";
>    };
>  
> -  buildInputs = 
> -    [ cmake fuse asciidoc libxml2 libxslt docbook_xml_dtd_412 docbook_xsl
> +  buildInputs =
> +    [ cmake db fuse asciidoc libxml2 libxslt docbook_xml_dtd_412 docbook_xsl
>        zlib boost pkgconfig judy pam makeWrapper

`cmake`, `pkgconfig`, and `makeWrapper` should go in `nativeBuildInputs`.

From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Mon, 15 Apr 2019 14:45:21 +0000
Message-ID: <59332.rc275396704@nixpkgs.nixlore.dev>
In-Reply-To: <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev> <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#discussion_r275396704
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,34 +1,35 @@
> [...]
> +  nativeBuildInputs = [ asciidoc xmlto docbook_xsl docbook_xml_dtd_45 libxslt libxml2 ];
> +  propagatedBuildInputs = [ mercurial ];
>  
>    doCheck = false;
>  
> -  installFlags = "HOME=\${out} install-doc";
> +  patches = [
> +    ./patches/./no-dynamic-git-version.patch

```suggestion
    ./patches/no-dynamic-git-version.patch
```

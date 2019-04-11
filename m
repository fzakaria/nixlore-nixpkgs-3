From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitAndTools.git-remote-hg: 0.2 -> 1.0.0
Date: Thu, 11 Apr 2019 21:52:07 +0000
Message-ID: <59332.rc274679819@nixpkgs.nixlore.dev>
In-Reply-To: <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
References: <59332@nixpkgs.nixlore.dev> <59332.patch.b353f4df1de2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59332#discussion_r274679819
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix b/pkgs/applications/version-management/git-and-tools/git-remote-hg/default.nix
> @@ -1,33 +1,32 @@
> [...]
>    asciidoc, xmlto, docbook_xsl, docbook_xml_dtd_45, libxslt, libxml2
>  }:
>  
>  stdenv.mkDerivation rec {
> -  rev = "e716a9e1a9e460a45663694ba4e9e8894a8452b2";
> -  version = "0.2-${rev}";
> +  version = "1.0.0";
>    name = "git-remote-hg-${version}";

```suggestion
  pname = "git-remote-hg";
```

Please reuse the attribute where it makes sense

> stdenv.mkDerivation may now be passed pname and version attributes instead of name, and will now automatically construct the package name by joining them with a dash.

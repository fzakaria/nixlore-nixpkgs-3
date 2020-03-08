From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] Cross compilation fixes (march 2020)
Date: Sun, 08 Mar 2020 11:14:18 +0000
Message-ID: <81858.rc389358926@nixpkgs.nixlore.dev>
In-Reply-To: <81858.patch.c6b320a6794b@nixpkgs.nixlore.dev>
References: <81858@nixpkgs.nixlore.dev> <81858.patch.c6b320a6794b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81858#discussion_r389358926
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/bubblewrap/default.nix b/pkgs/tools/admin/bubblewrap/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "08r0f4c3fjkb4zjrb4kkax1zfcgcgic702vb62sjjw5xfhppvzp5";
>    };
>  
> -  nativeBuildInputs = [ libcap libxslt docbook_xsl ];
> +  buildInputs = [ libcap libxslt docbook_xsl ];

That is for building manpage.

```suggestion
  nativeBuildInputs = [ libxslt docbook_xsl ];
  buildInputs = [ libcap ];
```

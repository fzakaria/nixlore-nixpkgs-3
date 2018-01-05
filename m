From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] newsboat: init at 2.10.2
Date: Fri, 05 Jan 2018 12:14:14 +0000
Message-ID: <33455.rc159863942@nixpkgs.nixlore.dev>
In-Reply-To: <33455.patch.f106e5f101e4@nixpkgs.nixlore.dev>
References: <33455@nixpkgs.nixlore.dev> <33455.patch.f106e5f101e4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33455#discussion_r159863942
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/newsboat/default.nix b/pkgs/applications/networking/feedreaders/newsboat/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +    substituteInPlace Makefile --replace "|| true" ""
> +  '';
> +
> +  nativeBuildInputs = [ asciidoc docbook_xml_dtd_45 libxslt docbook_xml_xslt ];
> +
> +  buildInputs
> +    = [ stfl sqlite curl gettext pkgconfig libxml2 json_c ncurses ]
> +      ++ stdenv.lib.optional stdenv.isDarwin makeWrapper;

`makeWrapper` and `pkgconfig` can be treated as native

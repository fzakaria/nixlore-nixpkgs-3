From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Fri, 17 Aug 2018 13:42:57 +0000
Message-ID: <43133.rc210912935@nixpkgs.nixlore.dev>
In-Reply-To: <43133.patch.3522d66f5a40@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.patch.3522d66f5a40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r210912935
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/plugins/sasl.nix b/pkgs/development/libraries/gsignond/plugins/sasl.nix
> @@ -0,0 +1,45 @@
> [...]
> +  buildInputs = [
> +    docbook_xml_dtd_43
> +    docbook_xml_dtd_45
> +    docbook_xsl
> +    glib
> +    gsasl
> +    gsignond
> +    gtk-doc

gtk-doc and docbook stuff is usually only used during build so it should go to `nativeBuildInputs`.

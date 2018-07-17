From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: 1.24.0 -> 1.26.0
Date: Tue, 17 Jul 2018 22:02:36 +0000
Message-ID: <43681.rc203196188@nixpkgs.nixlore.dev>
In-Reply-To: <43681.patch.ed8fbbbfa958@nixpkgs.nixlore.dev>
References: <43681@nixpkgs.nixlore.dev> <43681.patch.ed8fbbbfa958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43681#discussion_r203196188
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/lightdm/default.nix b/pkgs/applications/display-managers/lightdm/default.nix
> @@ -1,33 +1,64 @@
> [...]
> +  
>    buildInputs = [
> -    pam libxcb glib libXdmcp itstool libxml2 libxklavier libgcrypt
> -    qt4 libaudit
> +    glib
> +    gnome3.yelp_tools
> +    gnome3.yelp_xsl
> +    itstool

gnome3.yelp_tools gnome3.yelp_xsl itstool libtool which and possibly libxml2 should go to `nativeBuildInputs`

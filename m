From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add adwaita-qt & qgnomeplatform
Date: Tue, 25 Sep 2018 01:57:37 +0000
Message-ID: <47305.rc220039547@nixpkgs.nixlore.dev>
In-Reply-To: <47305.patch.6793313708a5@nixpkgs.nixlore.dev>
References: <47305@nixpkgs.nixlore.dev> <47305.patch.6793313708a5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47305#discussion_r220039547
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qgnomeplatform/default.nix b/pkgs/development/libraries/qgnomeplatform/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +      --replace "\$\$[QT_INSTALL_PLUGINS]" "$out/$qtPluginPrefix"
> +  '';
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "QPlatformTheme for a better Qt application inclusion in GNOME";
> +    homepage = https://github.com/FedoraQt/QGnomePlatform;
> +    license = licenses.lgpl21;

Should be `lgpl21Plus`, see the comment in the cpp files.

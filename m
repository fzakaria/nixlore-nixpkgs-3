From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Vala cleanup
Date: Tue, 19 Dec 2017 07:35:45 +0000
Message-ID: <32833.rc157680638@nixpkgs.nixlore.dev>
In-Reply-To: <32833.rc157680030@nixpkgs.nixlore.dev>
References: <32833@nixpkgs.nixlore.dev> <32833.rc157680030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32833#discussion_r157680638
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libskk/default.nix b/pkgs/development/libraries/libskk/default.nix
> @@ -1,22 +1,22 @@
> [...]
> +    rev = version;
> +    sha256 = "092bjir866f350s4prq9q0yg34s91vmr8wbgf2vh3kcax1yj1axm";
>    };
>  
>    buildInputs = [ skk-dicts ];
> -  nativeBuildInputs = [ vala gnome_common gobjectIntrospection libtool intltool pkgconfig ];
> -  propagatedBuildInputs = [ libgee_0_8 json_glib ];
> +  nativeBuildInputs = [ vala gnome_common gobjectIntrospection libtool gettext pkgconfig ];

`intltool` is basically abandoned now and `gettext` should be able to do all the things you needed `intltool` for. Though the helper commands are different so you can only drop intltools when a package does so (reading changelogs is useful). See also https://wiki.gnome.org/Initiatives/GnomeGoals/GettextMigration

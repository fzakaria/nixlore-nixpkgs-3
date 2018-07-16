From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: optionally build gnome-keyring and libsecret credential helpers
Date: Mon, 16 Jul 2018 18:11:20 +0000
Message-ID: <43616.rc202773579@nixpkgs.nixlore.dev>
In-Reply-To: <43616.patch.e161b00d5541@nixpkgs.nixlore.dev>
References: <43616@nixpkgs.nixlore.dev> <43616.patch.e161b00d5541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43616#discussion_r202773579
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -65,7 +68,9 @@ stdenv.mkDerivation {
>      ++ stdenv.lib.optionals perlSupport [ perl ]
>      ++ stdenv.lib.optionals guiSupport [tcl tk]
>      ++ stdenv.lib.optionals withpcre2 [ pcre2 ]
> -    ++ stdenv.lib.optionals stdenv.isDarwin [ darwin.Security ];
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ darwin.Security ]
> +    ++ stdenv.lib.optionals withLibsecret [ pkgconfig glib libsecret ]
> +    ++ stdenv.lib.optionals withGnomeKeyring [ pkgconfig glib libgnome-keyring ];

`libgnome-keyring` is deprecated in favour of `libsecret`, we do not want to use it.

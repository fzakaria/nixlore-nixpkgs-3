From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: optionally build gnome-keyring and libsecret credential helpers
Date: Tue, 17 Jul 2018 16:57:30 +0000
Message-ID: <43616.rc203100526@nixpkgs.nixlore.dev>
In-Reply-To: <43616.rc202773579@nixpkgs.nixlore.dev>
References: <43616@nixpkgs.nixlore.dev> <43616.rc202773579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43616#discussion_r203100526
X-GitHub-Login: benley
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

aha, good to know.  I was having trouble figuring out which one of those was deprecated in favor of the other; I'll drop the gnome-keyring version.

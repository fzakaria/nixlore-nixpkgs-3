From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac-with-xcas: fix build
Date: Mon, 25 Nov 2019 20:33:07 +0000
Message-ID: <74068.rc350408680@nixpkgs.nixlore.dev>
In-Reply-To: <74068.patch.3041e577883a@nixpkgs.nixlore.dev>
References: <74068@nixpkgs.nixlore.dev> <74068.patch.3041e577883a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74068#discussion_r350408680
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/giac/default.nix b/pkgs/applications/science/math/giac/default.nix
> @@ -104,7 +103,7 @@ stdenv.mkDerivation rec {
>      description = "A free computer algebra system (CAS)";
>      homepage = "https://www-fourier.ujf-grenoble.fr/~parisse/giac.html";
>      license = licenses.gpl3Plus;
> -    platforms = platforms.unix;
> +    platforms = platforms.linux;

Xcas is supposed to work on macos, and it used to (see #45364). cc @jbaum98 ?
In the worst case, it should be `platforms = if enableGui then linux else unix`.

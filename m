From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] claws-mail: add support for python plugin
Date: Fri, 01 Jun 2018 19:03:43 +0000
Message-ID: <41357.rc192488239@nixpkgs.nixlore.dev>
In-Reply-To: <41357.patch.e01a2dec8be0@nixpkgs.nixlore.dev>
References: <41357@nixpkgs.nixlore.dev> <41357.patch.e01a2dec8be0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41357#discussion_r192488239
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -41,18 +41,19 @@ stdenv.mkDerivation rec {
> [...]
>    postPatch = ''
>      substituteInPlace src/procmime.c \
>          --subst-var-by MIMEROOTDIR ${shared-mime-info}/share
>    '';
>  
> -  nativeBuildInputs = [ pkgconfig wrapGAppsHook ];
> +  nativeBuildInputs = [ autoreconfHook pkgconfig wrapGAppsHook python2Packages.wrapPython ];
> +  propagatedBuildInputs = with python2Packages; [ python ] ++ optional enablePluginPython [ pygtk pygobject2 ];

You should use `optionals` with lists.

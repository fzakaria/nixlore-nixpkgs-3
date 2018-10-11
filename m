From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add licenses
Date: Thu, 11 Oct 2018 13:28:54 +0000
Message-ID: <48209.rc224447560@nixpkgs.nixlore.dev>
In-Reply-To: <48209.rc224439768@nixpkgs.nixlore.dev>
References: <48209@nixpkgs.nixlore.dev> <48209.rc224439768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48209#discussion_r224447560
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwacom/default.nix b/pkgs/development/libraries/libwacom/default.nix
> @@ -16,5 +16,6 @@ stdenv.mkDerivation rec {
>      platforms = platforms.linux;
>      homepage = https://sourceforge.net/projects/linuxwacom/;
>      description = "Libraries, configuration, and diagnostic tools for Wacom tablets running under Linux";
> +    license = licenses.gpl2Plus;

Okay, I'll change that. Do you think its a good idea to update the library in this PR as well?

Regarding the license, [this site](https://fedoraproject.org/wiki/Licensing:MIT) has a list of MIT variants. The one used in `libwacom` seems to be some kind of mixture of some of these, especially the "old style" ones.
I think that they are probably functionally identical. Is it safe to use `licenses.mit` here?

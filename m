From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: add openlilylib-fonts and lilypond-with-fonts
Date: Mon, 06 Mar 2017 09:52:39 +0000
Message-ID: <23548.rc104376887@nixpkgs.nixlore.dev>
In-Reply-To: <23548.patch.f497421e148d@nixpkgs.nixlore.dev>
References: <23548@nixpkgs.nixlore.dev> <23548.patch.f497421e148d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23548#discussion_r104376887
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/with-fonts.nix b/pkgs/misc/lilypond/with-fonts.nix
> @@ -0,0 +1,28 @@
> +{ stdenv, lilypond, lndir }: fonts: stdenv.mkDerivation {

Could be the default value just use all OpenLilyPondFonts? Some people just want to get something working without having to override a package. Maybe an `all` attribute containing a list of all fonts.

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] purple-facebook: init at 66ee77378d82
Date: Sun, 09 Oct 2016 09:06:11 +0000
Message-ID: <19362.rc82518222@nixpkgs.nixlore.dev>
In-Reply-To: <19362.rc82506288@nixpkgs.nixlore.dev>
References: <19362@nixpkgs.nixlore.dev> <19362.rc82506288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19362#discussion_r82518222
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix b/pkgs/applications/networking/instant-messengers/pidgin-plugins/purple-facebook/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchurl, pidgin, glib, json_glib } :
> +
> +stdenv.mkDerivation rec {
> +  name = "purple-facebook-${version}";
> +  version = "66ee77378d82";

But do note that this _is_ a release version, so the clause "if the package is not a release but a commit" doesn't apply. The version parsing issue remains, of course.

From: "artemist" <artemist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Thu, 02 May 2019 14:39:46 +0000
Message-ID: <60747.rc280450175@nixpkgs.nixlore.dev>
In-Reply-To: <60747@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#discussion_r280450175
X-GitHub-Login: artemist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/irc/chatterino2/default.nix b/pkgs/applications/networking/irc/chatterino2/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, pkgconfig, fetchgit, qt5, boost, openssl }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "chatterino2";
> +  version = "2.0.4";
> +  name = "${pname}-${version}";
> +  src = fetchgit {
> +    url = "https://github.com/fourtf/${pname}.git";

You can use `fetchFromGitHub` instead of `fetchgit` here.

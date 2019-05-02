From: "rexim" <rexim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatterino2: init at unstable-2019-05-11
Date: Thu, 02 May 2019 14:50:07 +0000
Message-ID: <60747.rc280455110@nixpkgs.nixlore.dev>
In-Reply-To: <60747.rc280450175@nixpkgs.nixlore.dev>
References: <60747@nixpkgs.nixlore.dev> <60747.rc280450175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60747#discussion_r280455110
X-GitHub-Login: rexim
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

Oh, ok! After a brief googling I came to a conclusion that `fetchFromGitHub` doesn't support submodules. Just double checked the source code and noticed `fetchSubmodules`. I'll try it now. Thanks!

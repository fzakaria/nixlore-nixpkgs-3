From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nordlicht: init at 0.4.5
Date: Fri, 11 Oct 2019 01:41:18 +0000
Message-ID: <70944.rc333798653@nixpkgs.nixlore.dev>
In-Reply-To: <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
References: <70944@nixpkgs.nixlore.dev> <70944.patch.7afd6249f8f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70944#discussion_r333798653
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/nordlicht/default.nix b/pkgs/tools/video/nordlicht/default.nix
> @@ -0,0 +1,34 @@
> +{ stdenv, fetchFromGitHub, cmake, ffmpeg, popt, help2man }:
> +    with cmake;
> +    stdenv.mkDerivation rec {
> +        name = "nordlicht-${version}";
> +        version = "0.4.5-git.7ad3f008.4b1751bd";

please use an official release, if you can't use it for some reason (necessary patches), then please reference the date of the commit:
`unstable-YYYY-MM-DD`

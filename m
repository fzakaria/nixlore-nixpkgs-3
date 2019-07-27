From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wmc-mpris: init at 2019-04-12
Date: Sat, 27 Jul 2019 13:37:58 +0000
Message-ID: <64891.rc307965488@nixpkgs.nixlore.dev>
In-Reply-To: <64891.rc307961568@nixpkgs.nixlore.dev>
References: <64891@nixpkgs.nixlore.dev> <64891.rc307961568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64891#discussion_r307965488
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/web-media-controller/default.nix b/pkgs/applications/misc/web-media-controller/default.nix
> @@ -0,0 +1,30 @@
> +{ stdenv, fetchFromGitHub, cmake, pkgconfig, glib, pcre, json-glib }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "wmc-mpris";
> +  name = "${pname}-unstable";

I'm not sure I understand your intention. Would you be satisfied with a date given as a pseudo version? Perhaps more similarly to the way this is done in [`xsel`](https://github.com/NixOS/nixpkgs/blob/962c1884d5b81434f80094e536c7b57f7b17330e/pkgs/tools/misc/xsel/default.nix#L4-L6)?

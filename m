From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] librepcb-unstable: init at 2017-12-29
Date: Tue, 09 Jan 2018 00:03:26 +0000
Message-ID: <33630.rc160288489@nixpkgs.nixlore.dev>
In-Reply-To: <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
References: <33630@nixpkgs.nixlore.dev> <33630.patch.900e9713c42a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33630#discussion_r160288489
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/librepcb/default.nix b/pkgs/applications/science/electronics/librepcb/default.nix
> @@ -0,0 +1,29 @@
> +{ stdenv, fetchgit, qtbase, qttools, qmake, mesa, openssl, zlib }:
> +
> +stdenv.mkDerivation rec {
> +	name = "librepcb-unstable";
> +	version = "2017-12-29";

usually `-` should not be part of the version. Everything after the last `-` denotes the package version.

Also `version` is not a (formal?) required attribute. Often it is just used as convenient way to share the version string across multiple place within a package.

You should probably rewrite the beginning of your deriviation to look like this:

```
stdenv.mkDerivation rec {
  version = "0.git.20171229";
  name = "librepcb-${version}";
  …
}
```

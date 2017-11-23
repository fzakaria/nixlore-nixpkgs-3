From: "disassembler" <disassembler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oneko: init at 1.2.5
Date: Thu, 23 Nov 2017 02:08:05 +0000
Message-ID: <31956.rc152714300@nixpkgs.nixlore.dev>
In-Reply-To: <31956.patch.ecdc401cc3cc@nixpkgs.nixlore.dev>
References: <31956@nixpkgs.nixlore.dev> <31956.patch.ecdc401cc3cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31956#discussion_r152714300
X-GitHub-Login: disassembler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/oneko/default.nix b/pkgs/applications/misc/oneko/default.nix
> @@ -0,0 +1,48 @@
> +{ stdenv, fetchurl, xorg, x11 }:
> +
> +let version = "1.2.sakura.5";
> +    vname = "1.2.5";
> +in stdenv.mkDerivation rec {
> +  name = "oneko-" + vname;
> +  src = fetchurl {
> +    url = "http://www.daidouji.com/oneko/distfiles/oneko-"

same here, use "http://foo-${var}"

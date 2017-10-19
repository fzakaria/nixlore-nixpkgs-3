From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dump1090: init at bff92c4
Date: Thu, 19 Oct 2017 01:59:51 +0000
Message-ID: <30559.rc145585283@nixpkgs.nixlore.dev>
In-Reply-To: <30559.patch.7d52814ba56b@nixpkgs.nixlore.dev>
References: <30559@nixpkgs.nixlore.dev> <30559.patch.7d52814ba56b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30559#discussion_r145585283
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/dump1090/default.nix b/pkgs/applications/misc/dump1090/default.nix
> @@ -0,0 +1,35 @@
> +{ stdenv, fetchgit, gnumake, pkgconfig, libusb, rtl-sdr }:
> +
> +stdenv.mkDerivation rec {
> +  name = "dump1090";
> +
> +  src = fetchgit {

`fetchFromGitHub` is faster.

From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mmh: init at 0.4
Date: Fri, 13 Mar 2020 03:06:02 +0000
Message-ID: <75312.rc392009237@nixpkgs.nixlore.dev>
In-Reply-To: <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
References: <75312@nixpkgs.nixlore.dev> <75312.patch.b1c71ebe2b6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75312#discussion_r392009237
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mmh/default.nix b/pkgs/applications/networking/mailreaders/mmh/default.nix
> @@ -0,0 +1,21 @@
> +{ stdenv, fetchurl, ncurses, autoconf, automake, flex }:
> +stdenv.mkDerivation rec {
> +  pname = "mmh-unstable";
> +  version = "2019-09-08";
> +  buildInputs = [ ncurses autoconf automake flex ];

`autoconf`, `automake` and `flex` usually go to `nativeBuildInputs`. You could use `autoreconfHook` instead (it also goes to `nativeBuildInputs`).

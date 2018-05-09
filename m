From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Netperf love
Date: Wed, 09 May 2018 07:33:59 +0000
Message-ID: <40202.rc186954030@nixpkgs.nixlore.dev>
In-Reply-To: <40202.patch.5c34552a1d90@nixpkgs.nixlore.dev>
References: <40202@nixpkgs.nixlore.dev> <40202.patch.5c34552a1d90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40202#discussion_r186954030
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/netperf/default.nix b/pkgs/applications/networking/netperf/default.nix
> @@ -1,21 +1,29 @@
> -{ stdenv, fetchFromGitHub }:
> +{ glibc, libsmbios, stdenv, autoreconfHook, fetchFromGitHub }:
>  
>  stdenv.mkDerivation rec {
> -  name = "netperf-2.7.0";
> +  name = "netperf-git";

Please make it date with the day of commit instead (ex. 2018-05-09).

From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Initial commit of Google's packetdrill
Date: Fri, 10 Mar 2017 00:40:49 +0000
Message-ID: <23679.rc105307108@nixpkgs.nixlore.dev>
In-Reply-To: <23679.patch.fd3a47f91e07@nixpkgs.nixlore.dev>
References: <23679@nixpkgs.nixlore.dev> <23679.patch.fd3a47f91e07@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23679#discussion_r105307108
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/packetdrill/default.nix b/pkgs/tools/networking/packetdrill/default.nix
> @@ -0,0 +1,25 @@
> +{ pkgs ? import <nixpkgs> {} }:
> +pkgs.stdenv.mkDerivation {
> +  version = "1.0";
> +  name = "packetdrill-${version}";

The attrset passed to `mkDerivation` must be `rec` for values to refer to other attrs in the same set.

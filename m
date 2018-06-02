From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: Add NetworkManager-sstp
Date: Sat, 02 Jun 2018 11:47:31 +0000
Message-ID: <28616.rc192557777@nixpkgs.nixlore.dev>
In-Reply-To: <28616.patch.b074e55c865a@nixpkgs.nixlore.dev>
References: <28616@nixpkgs.nixlore.dev> <28616.patch.b074e55c865a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28616#discussion_r192557777
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/sstp.nix b/pkgs/tools/networking/network-manager/sstp.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, networkmanager, sstp-client, ppp, intltool
> +, pkgconfig, libsecret, withGnome ? true, gnome3 }:
> +
> +stdenv.mkDerivation rec {
> +  name    = "${pname}${if withGnome then "-gnome" else ""}-${version}";
> +  pname   = "NetworkManager-sstp";
> +  major   = "1.2";

Why are you splitting the version?

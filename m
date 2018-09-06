From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] noti: init at 3.1.0
Date: Thu, 06 Sep 2018 08:22:40 +0000
Message-ID: <46111.rc215535908@nixpkgs.nixlore.dev>
In-Reply-To: <46111.patch.f1c30cf77227@nixpkgs.nixlore.dev>
References: <46111@nixpkgs.nixlore.dev> <46111.patch.f1c30cf77227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46111#discussion_r215535908
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/noti/default.nix b/pkgs/tools/misc/noti/default.nix
> @@ -0,0 +1,43 @@
> +{ stdenv, fetchzip }:
> +
> +stdenv.mkDerivation rec {
> +  name = "noti-${version}";
> +  version = "3.1.0";
> +
> +  src = fetchzip {
> +    url = "https://github.com/variadico/noti/releases/download/${version}/noti${version}.linux-amd64.tar.gz";

This ought to use the source distribution and build the package unless there's *very* good reason not to. Is there?

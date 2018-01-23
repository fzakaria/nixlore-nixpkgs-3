From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Misc cross fixes
Date: Tue, 23 Jan 2018 00:35:30 +0000
Message-ID: <34176.rc163113887@nixpkgs.nixlore.dev>
In-Reply-To: <34176.patch.60d5e68a259f@nixpkgs.nixlore.dev>
References: <34176@nixpkgs.nixlore.dev> <34176.patch.60d5e68a259f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34176#discussion_r163113887
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libedit/default.nix b/pkgs/development/libraries/libedit/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ];
>  
>    # Have `configure' avoid `/usr/bin/nroff' in non-chroot builds.
> -  NROFF = "${groff}/bin/nroff";

We can also use `buildPackages.groff` here, but just removing is fine too.

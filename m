From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio: fix build for gcc6
Date: Mon, 25 Sep 2017 12:57:56 +0000
Message-ID: <29740.rc140767566@nixpkgs.nixlore.dev>
In-Reply-To: <29740.patch.a5aeaee65e7e@nixpkgs.nixlore.dev>
References: <29740@nixpkgs.nixlore.dev> <29740.patch.a5aeaee65e7e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29740#discussion_r140767566
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/default.nix b/pkgs/applications/misc/gnuradio/default.nix
> @@ -41,6 +41,7 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  patches = [ ./gnuradio-gcc7.patch ];

Is there an external source for the patch? If possible, fetch it instead of checking it into the repository.

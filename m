From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sisco.lv2: init at 0.7.0
Date: Fri, 09 Dec 2016 11:31:02 +0000
Message-ID: <20868.rc91701208@nixpkgs.nixlore.dev>
In-Reply-To: <20868.patch.98f910d7cb87@nixpkgs.nixlore.dev>
References: <20868@nixpkgs.nixlore.dev> <20868.patch.98f910d7cb87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20868#discussion_r91701208
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sisco.lv2/default.nix b/pkgs/applications/audio/sisco.lv2/default.nix
> @@ -1,33 +1,35 @@
> -{ stdenv, fetchurl, lv2, pkgconfig, mesa, cairo, pango, libjack2 }:
> +{ stdenv, fetchFromGitHub, lv2, pkgconfig, mesa, cairo, pango, libjack2 }:
>  
>  let
> -  name = "sisco.lv2-${version}";
> +  name = "sisco.lv2-${src.rev}";

the previous change was correct. The version shouldn't be prefixed with "v", it breaks the update detection otherwise.

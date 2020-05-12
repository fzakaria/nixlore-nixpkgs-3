From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Tue, 12 May 2020 19:31:50 +0000
Message-ID: <87653.rc423982019@nixpkgs.nixlore.dev>
In-Reply-To: <87653.rc423927738@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev> <87653.rc423927738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#discussion_r423982019
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/web/deno/default.nix b/pkgs/development/web/deno/default.nix
> @@ -0,0 +1,59 @@
> +{ stdenv, fetchurl, fetchFromGitHub, rustPlatform, python27 }:
> +
> +let
> +  arch = if stdenv.isDarwin then "x86_64-apple-darwin" else "x86_64-unknown-linux-gnu";

Sure
I'm moving it over to a setup similar to firecracker ([link](https://github.com/NixOS/nixpkgs/blob/f83c5d3432d302125cd3f5ca2ee7f44934077fe0/pkgs/applications/virtualization/firecracker/default.nix)) because I noticed each of these libraries will have a different sha sum

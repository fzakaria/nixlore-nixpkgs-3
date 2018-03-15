From: "jfrankenau" <jfrankenau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpx: init at 2.5.2
Date: Thu, 15 Mar 2018 23:41:50 +0000
Message-ID: <37150.rc174964597@nixpkgs.nixlore.dev>
In-Reply-To: <37150.patch.628f4e468a44@nixpkgs.nixlore.dev>
References: <37150@nixpkgs.nixlore.dev> <37150.patch.628f4e468a44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37150#discussion_r174964597
X-GitHub-Login: jfrankenau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gpx/default.nix b/pkgs/applications/misc/gpx/default.nix
> @@ -0,0 +1,23 @@
> +{ stdenv, fetchFromGitHub, autoreconfHook }:
> +
> +stdenv.mkDerivation rec {
> +  name = "gpx-${version}";
> +  version = "2.5.2";
> +
> +  buildInputs = [ autoreconfHook ];

Use `nativeBuildInputs` instead.

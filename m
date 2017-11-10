From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libertinus: init at 6.4
Date: Fri, 10 Nov 2017 19:07:06 +0000
Message-ID: <31461.rc150314168@nixpkgs.nixlore.dev>
In-Reply-To: <31461.patch.5003f48eafeb@nixpkgs.nixlore.dev>
References: <31461@nixpkgs.nixlore.dev> <31461.patch.5003f48eafeb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31461#discussion_r150314168
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/libertinus/default.nix b/pkgs/data/fonts/libertinus/default.nix
> @@ -0,0 +1,32 @@
> +{ stdenv, fetchFromGitHub }:
> +
> +stdenv.mkDerivation rec {
> +  name = "libertinus-${rev}";
> +  rev = "v6.4";

The version must start with a digit. Use `rev = "v${version}"` below.

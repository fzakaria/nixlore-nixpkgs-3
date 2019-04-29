From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Mon, 29 Apr 2019 15:53:21 +0000
Message-ID: <60417.rc279425802@nixpkgs.nixlore.dev>
In-Reply-To: <60417.rc279350778@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev> <60417.rc279350778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#discussion_r279425802
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/termshark/default.nix b/pkgs/tools/networking/termshark/default.nix
> @@ -0,0 +1,27 @@
> +{ stdenv, fetchFromGitHub, go }:
> +
> +stdenv.mkDerivation rec {
> +  name = "termshark-${version}";

I invite you to grep  pkgs/stdenv/generic/make-derivation.nix for pname and you will see that name = pname + version if name is not set. It's in general more elegant to set pname instead of name except if you need to use name later in the derivation, in the url for instance.

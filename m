From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej-bin: init at 414
Date: Sun, 28 Apr 2019 14:55:29 +0000
Message-ID: <59718.rc279198402@nixpkgs.nixlore.dev>
In-Reply-To: <59718.rc275890610@nixpkgs.nixlore.dev>
References: <59718@nixpkgs.nixlore.dev> <59718.rc275890610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59718#discussion_r279198402
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/bluej-bin/default.nix b/pkgs/applications/editors/bluej-bin/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl, makeWrapper, unzip, jetbrains
> +}:
> +let
> +  version = "414";
> +in
> +stdenv.mkDerivation {
> +  name = "bluej-bin-${version}";
> +  src = fetchurl {

What steps does Debian take to avoid an interactive installer? Is it just a simple flag, or more involved?

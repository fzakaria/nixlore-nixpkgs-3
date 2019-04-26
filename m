From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epubcheck: init at 4.2.0
Date: Fri, 26 Apr 2019 21:36:04 +0000
Message-ID: <60218.rc279110818@nixpkgs.nixlore.dev>
In-Reply-To: <60218.patch.5f6ddc2747b8@nixpkgs.nixlore.dev>
References: <60218@nixpkgs.nixlore.dev> <60218.patch.5f6ddc2747b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60218#discussion_r279110818
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/epubcheck/default.nix b/pkgs/tools/text/epubcheck/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv, fetchzip
> +, jre, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  pname = "epubcheck";
> +  version = "4.2.0";
> +
> +  src = fetchzip {

fetchFromGitHub is preferred here

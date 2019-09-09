From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] micronaut init at 1.2.1
Date: Mon, 09 Sep 2019 08:12:51 +0000
Message-ID: <68263.rc322112628@nixpkgs.nixlore.dev>
In-Reply-To: <68263.rc322007268@nixpkgs.nixlore.dev>
References: <68263@nixpkgs.nixlore.dev> <68263.rc322007268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68263#discussion_r322112628
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/micronaut/default.nix b/pkgs/development/tools/micronaut/default.nix
> @@ -0,0 +1,33 @@
> +{ stdenv, fetchzip, jdk, makeWrapper }:
> +
> +stdenv.mkDerivation rec {
> +  name = "micronaut-${version}";
> +  version = "1.2.1";
> +  src = fetchzip {

I actually overlooked that the URL points to Github. In that case `fetchFromGitHub` would best function to fetch the sources.

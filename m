From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ili2c: init at 5.0.0
Date: Tue, 16 Jul 2019 07:59:45 +0000
Message-ID: <56893.rc303773215@nixpkgs.nixlore.dev>
In-Reply-To: <56893.rc303222522@nixpkgs.nixlore.dev>
References: <56893@nixpkgs.nixlore.dev> <56893.rc303222522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56893#discussion_r303773215
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/ili2c/default.nix b/pkgs/tools/misc/ili2c/default.nix
> @@ -0,0 +1,38 @@
> +{ stdenv, fetchFromGitHub, jdk, ant, makeWrapper, jre }:
> +
> +stdenv.mkDerivation rec {
> +  name = "ili2c-${version}";
> +  version = "4.7.11";
> +
> +  buildInputs = [ ant jdk makeWrapper ];

> I'm also under the impression you should have a `propagatedBuildInputs = [ jre ];`

Should I? The `ili2c` command seems to run fine without specifying that (and I don't have any JRE installed system-wide). Or would that be needed if other software wants to use ili2c as a library? (Which might happen, as AFAIK [ili2db](https://www.interlis.ch/downloads/ili2db) depends on ili2c. Though then I should probably put the ili2c JAR in `$out/share/java` instead of a "private" (package-specific) subfolder?)

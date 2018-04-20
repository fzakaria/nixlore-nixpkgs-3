From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnushogi: init at 1.4.2
Date: Fri, 20 Apr 2018 18:56:19 +0000
Message-ID: <39275.rc183141243@nixpkgs.nixlore.dev>
In-Reply-To: <39275.patch.4a78942c7586@nixpkgs.nixlore.dev>
References: <39275@nixpkgs.nixlore.dev> <39275.patch.4a78942c7586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39275#discussion_r183141243
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gnushogi/default.nix b/pkgs/games/gnushogi/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "gnushogi-${version}";
> +  version = "1.4.2";
> +  buildInputs = [ zlib ];
> +
> +  src = fetchurl {
> +    url = "https://ftp.gnu.org/gnu/gnushogi/${name}.tar.gz";

If possible, we prefer to use mirror://gnu/ here.

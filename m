From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bashdb: init at 4.4-0.92
Date: Sun, 29 Jan 2017 19:41:10 +0000
Message-ID: <22275.rc98361148@nixpkgs.nixlore.dev>
In-Reply-To: <22275.patch.7415f2ddb720@nixpkgs.nixlore.dev>
References: <22275@nixpkgs.nixlore.dev> <22275.patch.7415f2ddb720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22275#discussion_r98361148
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -0,0 +1,17 @@
> +{ stdenv, fetchurl }:
> +
> +stdenv.mkDerivation {
> +  name = "bashdb-4.4-0.92";
> +
> +  src = fetchurl {
> +    url =  "mirror://sourceforge/sourceforge/bashdb/bashdb-4.4-0.92.tar.bz2";

What about using `mirror://sourceforge/bashdb` (instead of `sourceforge/sourceforge/bashdb`)

Also, consider re-using `name` (or factoring out a `version` attr) in `src.url`.

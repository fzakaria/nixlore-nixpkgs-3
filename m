From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchipfs: draft
Date: Sat, 08 Oct 2016 14:13:34 +0000
Message-ID: <18296.rc82503110@nixpkgs.nixlore.dev>
In-Reply-To: <18296.patch.63dbd0fb03ff@nixpkgs.nixlore.dev>
References: <18296@nixpkgs.nixlore.dev> <18296.patch.63dbd0fb03ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18296#discussion_r82503110
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hello/default.nix b/pkgs/applications/misc/hello/default.nix
> @@ -1,11 +1,12 @@
> [...]
>  stdenv.mkDerivation rec {
>    name = "hello-2.10";
>  
> -  src = fetchurl {
> -    url = "mirror://gnu/hello/${name}.tar.gz";
> -    sha256 = "0ssi1wpaf7plaswqqjwigppsg5fyh99vdlb9kzl7c9lng89ndq1i";
> +  src = fetchipfs {
> +    url    = "https://ftp.gnu.org/gnu/hello/hello-2.10.tar.gz";

I think it would make sense to be able to specify a `fetch*` function here so other fetchers would also be supported, like `fetchFromGitHub`?

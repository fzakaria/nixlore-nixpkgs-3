From: "knupfer" <knupfer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fetchipfs: draft
Date: Fri, 09 Dec 2016 11:19:50 +0000
Message-ID: <18296.rc91699984@nixpkgs.nixlore.dev>
In-Reply-To: <18296.rc82503110@nixpkgs.nixlore.dev>
References: <18296@nixpkgs.nixlore.dev> <18296.rc82503110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18296#discussion_r91699984
X-GitHub-Login: knupfer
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

I don't think that that would be possible. The hash must be a recursive hash of the unpacked source, so this part has to be hard coded and wouldn't be possible with other fetchers.

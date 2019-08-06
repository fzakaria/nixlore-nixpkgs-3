From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] xmloscopy: 0.1.2 -> 0.1.3
Date: Tue, 06 Aug 2019 02:40:36 +0000
Message-ID: <66146.rc310861892@nixpkgs.nixlore.dev>
In-Reply-To: <66146.patch.4ec201e7b73d@nixpkgs.nixlore.dev>
References: <66146@nixpkgs.nixlore.dev> <66146.patch.4ec201e7b73d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66146#discussion_r310861892
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/xml/xmloscopy/default.nix b/pkgs/tools/text/xml/xmloscopy/default.nix
> @@ -5,8 +5,8 @@ fzf, coreutils, libxml2, libxslt, jing, findutils, gnugrep, gnused,
> [...]
>  stdenv.mkDerivation rec {
> -  name = "xmloscopy-${version}";
> -  version = "0.1.2";
> +  pname = "xmloscopy";
> +  version = "0.1.3";
>  
>    buildInputs = [
>      makeWrapper

not part of your changes, but I think this is "more correct". Doesn't change closure size though, so I guess it doesn't really matter.
```suggestion
  nativeBuildInputs = [  makeWrapper ];
```

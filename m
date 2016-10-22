From: "hharnisc" <hharnisc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Hyperterm: 0.7.6 -> (Hyper) 0.8.3
Date: Sat, 22 Oct 2016 19:53:11 +0000
Message-ID: <19782.rc84584103@nixpkgs.nixlore.dev>
In-Reply-To: <19782.rc84583706@nixpkgs.nixlore.dev>
References: <19782@nixpkgs.nixlore.dev> <19782.rc84583706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19782#discussion_r84584103
X-GitHub-Login: hharnisc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/hyper/default.nix b/pkgs/applications/misc/hyper/default.nix
> @@ -11,11 +11,11 @@ let
>    ];
>  in
>  stdenv.mkDerivation rec {
> -  version = "0.7.6";
> -  name = "hyperterm-${version}";
> +  version = "0.8.3";
> +  name = "hyper-${version}";
>    src = fetchurl {

Thanks for the heads up @aske, would prefer to keep that a dpkg (at least for now). I was able to make the url a little nicer so it uses the version in the template:

```
url = "https://github.com/zeit/hyper/releases/download/${version}/hyper-${version}-amd64.deb";
```

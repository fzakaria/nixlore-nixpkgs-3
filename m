From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] Updates gstreamer and plugins to 1.14.0
Date: Sun, 01 Apr 2018 03:12:12 +0000
Message-ID: <38149.rc178447084@nixpkgs.nixlore.dev>
In-Reply-To: <38149.patch.edd17a0cabef@nixpkgs.nixlore.dev>
References: <38149@nixpkgs.nixlore.dev> <38149.patch.edd17a0cabef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38149#discussion_r178447084
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gstreamer/base/default.nix b/pkgs/development/libraries/gstreamer/base/default.nix
> @@ -15,24 +15,28 @@ stdenv.mkDerivation rec {
> [...]
> +    sha256 = "0h39bcp7fcd9kgb189lxr8l0hm0almvzpzgpdh1jpq2nzxh4d43y";
>    };
>  
>    outputs = [ "out" "dev" ];
>  
>    nativeBuildInputs = [
> -    pkgconfig python gobjectIntrospection
> +    pkgconfig python meson ninja

`gettext` is missing.

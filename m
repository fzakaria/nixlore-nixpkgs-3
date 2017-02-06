From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electricsheep: 2.6.8 -> 2.7b33
Date: Mon, 06 Feb 2017 15:42:01 +0000
Message-ID: <22285.rc99612473@nixpkgs.nixlore.dev>
In-Reply-To: <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
References: <22285@nixpkgs.nixlore.dev> <22285.patch.17d74c491214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22285#discussion_r99612473
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/screensavers/electricsheep/default.nix b/pkgs/misc/screensavers/electricsheep/default.nix
> @@ -1,22 +1,51 @@
> [...]
> +  pname = "electricsheep";
> +  version = "2.7b33-${stdenv.lib.strings.substring 0 7 rev}";
> +  rev = "598d93d90573b69559463567540aac8bc8a5b3f3";
>    
> -  src = fetchurl {
> -    url = "http://electricsheep.org/${name}.tar.gz";
> -    sha256 = "1flqcqfs75wg74hr5w85n6w8b26l4qrpwzi7fzylnry67yzf94y5";
> +  src = fetchgit {

I'd use `fetchFromGitHub` here and in the other one, which is quite a bit more efficient, especially for big repos.

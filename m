From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: fix 'locale' path
Date: Mon, 11 Jun 2018 15:21:50 +0000
Message-ID: <41843.rc194443934@nixpkgs.nixlore.dev>
In-Reply-To: <41843.rc194432898@nixpkgs.nixlore.dev>
References: <41843@nixpkgs.nixlore.dev> <41843.rc194432898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41843#discussion_r194443934
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/click/default.nix b/pkgs/development/python-modules/click/default.nix
> @@ -9,6 +9,13 @@ buildPythonPackage rec {
>      sha256 = "02qkfpykbq35id8glfgwc38yc430427yd05z1wc5cnld8zgicmgi";
>    };
>  
> +  patches = [
> +    (substituteAll {
> +      src = ./fix-paths.patch;
> +      locale = "${glibc.bin}/bin/locale";

so if you can use "unixtools.locale" here that would be more portable. we will eventually add more implementations - right now it is just the glibc one.

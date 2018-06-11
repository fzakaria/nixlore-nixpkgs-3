From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: fix 'locale' path
Date: Mon, 11 Jun 2018 16:21:07 +0000
Message-ID: <41843.rc194463398@nixpkgs.nixlore.dev>
In-Reply-To: <41843.rc194432898@nixpkgs.nixlore.dev>
References: <41843@nixpkgs.nixlore.dev> <41843.rc194432898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41843#discussion_r194463398
X-GitHub-Login: dtzWill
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

Apparently there's this: https://gitlab.com/rilian-la-te/musl-locales which I've packaged here: https://github.com/dtzWill/nixpkgs/tree/feature/musl-locales

The tool maybe kinda works--IIRC there's some environment variable to set that tells musl where to look? Honestly not sure :).

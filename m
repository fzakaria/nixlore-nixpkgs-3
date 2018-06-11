From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.click: fix 'locale' path
Date: Mon, 11 Jun 2018 16:52:51 +0000
Message-ID: <41843.rc194472984@nixpkgs.nixlore.dev>
In-Reply-To: <41843.rc194432898@nixpkgs.nixlore.dev>
References: <41843@nixpkgs.nixlore.dev> <41843.rc194432898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41843#discussion_r194472984
X-GitHub-Login: Mic92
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

How about os x in that case? Would the netbsd version work there?

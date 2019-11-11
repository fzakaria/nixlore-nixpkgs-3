From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxml2: 2.9.9 -> 2.9.10, libxslt: 1.1.33 -> 1.1.34, addressing CVE-2019-18197
Date: Mon, 11 Nov 2019 09:43:42 +0000
Message-ID: <73178.rc344627935@nixpkgs.nixlore.dev>
In-Reply-To: <73178.patch.c3c77ecfded8@nixpkgs.nixlore.dev>
References: <73178@nixpkgs.nixlore.dev> <73178.patch.c3c77ecfded8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73178#discussion_r344627935
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxml2/default.nix b/pkgs/development/libraries/libxml2/default.nix
> @@ -53,6 +53,12 @@ stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> +  # disable test that's problematic with newer pythons: see
> +  # https://mail.gnome.org/archives/xml/2017-August/msg00014.html
> +  preCheck = lib.optionalString (pythonSupport && !(python?pythonOlder && python.pythonOlder "3.5")) ''

`python?pythonOlder` did you notice an interpreter that did not have this? A common `passthru` is used for all Python interpreters.

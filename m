From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix source root locations.
Date: Thu, 02 Nov 2017 13:57:19 +0000
Message-ID: <31132.rc148539335@nixpkgs.nixlore.dev>
In-Reply-To: <31132.patch.8904ce343a67@nixpkgs.nixlore.dev>
References: <31132@nixpkgs.nixlore.dev> <31132.patch.8904ce343a67@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31132#discussion_r148539335
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/cd-dvd/unetbootin/default.nix b/pkgs/tools/cd-dvd/unetbootin/default.nix
> @@ -12,7 +12,9 @@ stdenv.mkDerivation rec {
>      sha256 = "18bbcrjk6ladr46kl3dvqz5pq2xcv4nnwmajqllb4sl3k1xqsngy";
>    };
>  
> -  sourceRoot = "source/src/unetbootin";
> +  setSourceRoot = ''
> +    sourceRoot=$(echo */src/unetbootin)
> +  '';

It's been suggested not to use "source" directly - https://github.com/NixOS/nixpkgs/pull/31106#issuecomment-341266441 - hence I changed it as per the comment.

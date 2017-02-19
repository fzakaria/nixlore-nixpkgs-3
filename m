From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix byobu, closes #14443
Date: Sun, 19 Feb 2017 07:55:58 +0000
Message-ID: <22774.rc101911103@nixpkgs.nixlore.dev>
In-Reply-To: <22774.patch.c7128d32fe3d@nixpkgs.nixlore.dev>
References: <22774@nixpkgs.nixlore.dev> <22774.patch.c7128d32fe3d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22774#discussion_r101911103
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/newt/default.nix b/pkgs/development/libraries/newt/default.nix
> @@ -1,31 +1,48 @@
> [...]
>  
>    src = fetchurl {
>      url = "https://fedorahosted.org/releases/n/e/newt/${name}.tar.gz";
> -    sha256 = "0hg2l0siriq6qrz6mmzr6l7rpl40ay56c8cak87rb2ks7s952qbs";
> +    sha256 = "101fzx5n711wj01rpkcixyfc1iklny8r9fdsgimaz5hrq9bdph08";
>    };
>  
> +  postUnpack = ''

this should only be done with `pythonSupport`

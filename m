From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP: gettext: refactor and split in multiple packages
Date: Fri, 07 Feb 2020 10:17:47 +0000
Message-ID: <79171.rc376314879@nixpkgs.nixlore.dev>
In-Reply-To: <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
References: <79171@nixpkgs.nixlore.dev> <79171.patch.539417ba74dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79171#discussion_r376314879
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gettext-runtime/default.nix b/pkgs/development/libraries/gettext-runtime/default.nix
> @@ -1,31 +1,29 @@
> [...]
> -        url = "https://git.savannah.gnu.org/cgit/gettext.git/patch?id=ec0e6b307456ceab352669ae6bccca9702108753";
> -        sha256 = "0xqs01c7xl7vmw6bqvsmrzxxjxk2a4spcdpmlwm3b4hi2wc2lxnf";
> -      });
> +  ] ++ lib.optional stdenv.isDarwin [
> +    ./gettext.git-ec0e6b307456ceab352669ae6bccca9702108753.patch
> +  ];
>  
>    outputs = [ "out" "man" "doc" "info" ];

Could you post `tree` of each package's output?

Maybe also `lib`

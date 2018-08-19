From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] molden: 5.7 -> 5.8.2
Date: Sun, 19 Aug 2018 09:31:19 +0000
Message-ID: <45303.rc211097378@nixpkgs.nixlore.dev>
In-Reply-To: <45303.rc211087385@nixpkgs.nixlore.dev>
References: <45303@nixpkgs.nixlore.dev> <45303.rc211087385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45303#discussion_r211097378
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/molden/default.nix b/pkgs/applications/science/chemistry/molden/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>                                    --replace 'sudo' "" \
>  				                          --replace '-C surf depend' '-C surf'
>       sed -in '/^# DO NOT DELETE THIS LINE/q;' surf/Makefile
> +     sed -i '/EXTEN.* = exten/d' makefile

OK, I implemented it as patch.

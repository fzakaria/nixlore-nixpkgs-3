From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] molden: 5.7 -> 5.8.2
Date: Sat, 18 Aug 2018 22:55:28 +0000
Message-ID: <45303.rc211087385@nixpkgs.nixlore.dev>
In-Reply-To: <45303.patch.04d283ecda19@nixpkgs.nixlore.dev>
References: <45303@nixpkgs.nixlore.dev> <45303.patch.04d283ecda19@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45303#discussion_r211087385
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/molden/default.nix b/pkgs/applications/science/chemistry/molden/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>                                    --replace 'sudo' "" \
>  				                          --replace '-C surf depend' '-C surf'
>       sed -in '/^# DO NOT DELETE THIS LINE/q;' surf/Makefile
> +     sed -i '/EXTEN.* = exten/d' makefile

Would it be possible to make a patch for at least `/makefile`? Otherwise it becomes hard to spot what needs to be changed after an update (especially w.r.t. automated updates).

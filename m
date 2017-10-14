From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqitch: fix on Darwin
Date: Sat, 14 Oct 2017 09:14:26 +0000
Message-ID: <30403.rc144690158@nixpkgs.nixlore.dev>
In-Reply-To: <30403.patch.b5610ed3f0cf@nixpkgs.nixlore.dev>
References: <30403@nixpkgs.nixlore.dev> <30403.patch.b5610ed3f0cf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30403#discussion_r144690158
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/sqitch/default.nix b/pkgs/development/tools/misc/sqitch/default.nix
> @@ -11,7 +11,9 @@ stdenv.mkDerivation {
>    installPhase = ''
>      mkdir -p $out/bin
>      for d in bin/sqitch etc lib share ; do
> -      ln -s ${sqitchModule}/$d $out/$d
> +      if [ -e ${sqitchModule}/$d ]; then

Can you add a comment or something? Otherwise it is not obvious why a condition is here.

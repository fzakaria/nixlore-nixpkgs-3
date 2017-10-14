From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqitch: fix on Darwin
Date: Sat, 14 Oct 2017 18:40:27 +0000
Message-ID: <30403.rc144700673@nixpkgs.nixlore.dev>
In-Reply-To: <30403.rc144690158@nixpkgs.nixlore.dev>
References: <30403@nixpkgs.nixlore.dev> <30403.rc144690158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30403#discussion_r144700673
X-GitHub-Login: LnL7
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

I'm pretty sure this is not darwin specific.

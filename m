From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Anki: Darwin support
Date: Wed, 11 Jan 2017 23:28:58 +0000
Message-ID: <21681.rc95696560@nixpkgs.nixlore.dev>
In-Reply-To: <21681.rc95553737@nixpkgs.nixlore.dev>
References: <21681@nixpkgs.nixlore.dev> <21681.rc95553737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21681#discussion_r95696560
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/mplayer/default.nix b/pkgs/applications/video/mplayer/default.nix
> @@ -199,6 +199,6 @@ stdenv.mkDerivation rec {
>      homepage = "http://mplayerhq.hu";
>      license = "GPL";
>      maintainers = [ stdenv.lib.maintainers.eelco stdenv.lib.maintainers.urkud ];
> -    platforms = stdenv.lib.platforms.linux;
> +    platforms = stdenv.lib.platforms.unix;

I personally don't like being to restrictive with the platforms, IMHO this should include all the platforms that are supported upstream even if they don't necessarily work (yet) in nixpkgs.

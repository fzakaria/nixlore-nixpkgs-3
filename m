From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Anki: Darwin support
Date: Wed, 11 Jan 2017 10:44:12 +0000
Message-ID: <21681.rc95553737@nixpkgs.nixlore.dev>
In-Reply-To: <21681.patch.0ede72738db3@nixpkgs.nixlore.dev>
References: <21681@nixpkgs.nixlore.dev> <21681.patch.0ede72738db3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21681#discussion_r95553737
X-GitHub-Login: mdaiter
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

Hesitations about changing this to "unix" when the title says "Darwin support". Unix is defined to be Linux, Darwin, FreeBSD, OpenBSD, NetBSD and Illumos; as defined here: https://github.com/NixOS/nixpkgs/blob/56904d7c423f2b13b37fbd29f39bbb4b52bc7824/lib/platforms.nix#L21 . This might want to be formatted as `with stdenv.lib.platforms; linux ++ darwin ;` to conform to the header.

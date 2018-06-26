From: "tenten8401" <tenten8401@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package Request: ocserv
Date: Tue, 26 Jun 2018 10:23:33 +0000
Message-ID: <42594.c400258647@nixpkgs.nixlore.dev>
In-Reply-To: <42594@nixpkgs.nixlore.dev>
References: <42594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42594#issuecomment-400258647
X-GitHub-Login: tenten8401
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any chance we could get the systemd service in there too, with maybe a
configurable path to your config file or something?

I'd like to say the Ubuntu one comes with a fairly basic systemd service.

On Tue, Jun 26, 2018, 4:50 AM Maximilian Bosch <notifications@github.com>
wrote:

> ok, there's a working derivation now:
>
> { stdenv, fetchFromGitLab, autoreconfHook, pkgconfig, nettle, gnutls, libev, protobufc, guile, geoip, libseccomp, gperf, readline
> }:
> stdenv.mkDerivation rec {
>   name = "name-${version}";
>   version = "0.12.1";
>
>   src = fetchFromGitLab {
>     owner = "openconnect";
>     repo = "ocserv";
>     rev = "ocserv_${stdenv.lib.replaceStrings [ "." ] [ "_" ] version}";
>     sha256 = "0jn91a50r3ryj1ph9fzxwy2va877b0b37ahargxzn7biccd8nh0y";
>   };
>
>   nativeBuildInputs = [ autoreconfHook pkgconfig ];
>   buildInputs = [ nettle gnutls libev protobufc guile.dev geoip libseccomp gperf readline.dev ];
>
>   meta = with stdenv.lib; {
>     homepage = https://gitlab.com/openconnect/ocserv;
>     license = licenses.gpl2;
>     description = "This program is openconnect VPN server (ocserv), a server for the openconnect VPN client.";
>     maintainers = with maintainers; [ ma27 ];
>   };
> }
>
> it seems to work, but I'd like to sufficiently test itbefore filing a
> patch. In case you'd like to try it out as well, go ahead %)
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/issues/42594#issuecomment-400231837>,
> or mute the thread
> <https://github.com/notifications/unsubscribe-auth/AF42h4Vkg9lVtlzlqFUk_LXYSEIIhWv5ks5uAfXXgaJpZM4U3AjH>
> .
>

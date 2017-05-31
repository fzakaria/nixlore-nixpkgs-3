From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SSL certificates: figure out how libs/apps find them by default
Date: Wed, 31 May 2017 09:27:01 +0000
Message-ID: <8247.c305136349@nixpkgs.nixlore.dev>
In-Reply-To: <8247@nixpkgs.nixlore.dev>
References: <8247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8247#issuecomment-305136349
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could someone, who knows what is going on with this stuff, write down some kind of documentation? I’m having really hard time figuring out how locating trusted roots works these days.

Am I right that the current plan (mostly implemented?) is to let all the packages locate system defaults the way they want _during runtime_ (while forcing them to use `$NIX_SSL_CERT_FILE` if it is defined) and to use the bundle from `pkgs.cacert` to verify sources _during build_? I can see the last part applied in lots of rust and go stuff, as well as in `fetchbower`, `fetchdarcs`, `fetchgit` and (I’m not sure if it is done the right way there) `fetchgx`, but not in `fetchurl` or other `fetch*` functions.

As far as I can tell this has been implemented for openssl, but is there a plan to force other ssl libraries (e.g. gnutls) to respect `$NIX_SSL_CERT_FILE`? I am only asking because fetching gpg keys currently fails on darwin exactly because gnutls does not seem to be capable of locating any certificates.

From: "rowhit" <rowhit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GnuTLS fails to build for non-default nix store: Several packages fails to build because of mismatched sha256 hash
Date: Sun, 10 Dec 2017 20:49:07 +0000
Message-ID: <32052.c350580500@nixpkgs.nixlore.dev>
In-Reply-To: <32052@nixpkgs.nixlore.dev>
References: <32052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32052#issuecomment-350580500
X-GitHub-Login: rowhit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The above did solve my issue and I am able to install packages. However, I am finding few more packages that are broken. 
- "fribidi"
  - src is not reachable.
  - Additionally I see the following error after fixing the default.nix for the above package:
  ./configure: line 13469: syntax error near unexpected token `GLIB,$GLIB_PACKAGE'
 ./configure: line 13469: `PKG_CHECK_MODULES(GLIB,$GLIB_PACKAGE >=$GLIB_MINVERSION)'
I do not know how to fix this. Possibly directly editing the configure script but when I look at the configure file there is no line 13469.

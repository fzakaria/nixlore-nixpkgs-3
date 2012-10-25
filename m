From: "falsifian" <falsifian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update libdrm and mesa to fix https://github.com/NixOS/nixpkgs/issues/163
Date: Thu, 25 Oct 2012 08:07:06 +0000
Message-ID: <171.c9769143@nixpkgs.nixlore.dev>
In-Reply-To: <171@nixpkgs.nixlore.dev>
References: <171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171#issuecomment-9769143
X-GitHub-Login: falsifian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am having trouble running pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl .  As suggested, I ran
  cat tarballs-7.7.list extra.list old.list | perl ./generate-expr-from-tarballs.pl
but the output ends with

  unpacking /nix/store/ma7zf63s40nflv1x4disa10phvaqcwr5-xorg-server-1.13.0.tar.bz2

  PROVIDES xorg-server
  collision with xorgserver at ./generate-expr-from-tarballs.pl line 99, <> line 191.

Eelco, it looks like you were the last one to run the script.  Is there something special you did to make the two versions of xorg-server coexist?

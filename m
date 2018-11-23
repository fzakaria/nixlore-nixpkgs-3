From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impure GNU specific sed usage
Date: Fri, 23 Nov 2018 15:25:51 +0000
Message-ID: <50952.c441267749@nixpkgs.nixlore.dev>
In-Reply-To: <50952@nixpkgs.nixlore.dev>
References: <50952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50952#issuecomment-441267749
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mic92 Is the `sed` in bold text below `gnused`?: 

>  stage2 = prevStage: let
>     persistent = self: super: with prevStage; {
>       inherit
>         zlib patchutils m4 scons flex perl bison unifdef unzip openssl python
>         libxml2 gettext sharutils gmp libarchive ncurses pkg-config libedit groff
>         openssh sqlite **sed** serf openldap db cyrus-sasl expat apr-util subversion xz
>         findfreetype libssh curl cmake autoconf automake libtool ed cpio coreutils
>         libssh2 nghttp2 libkrb5 python2 ninja;
> 

This is for the darwin platform. If that's the case, then I guess this can be closed. Is there also any documentation about how the various environments look like?

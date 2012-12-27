From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Allow /niximpure/impure.sh impurity, only for users wanting it
Date: Thu, 27 Dec 2012 22:52:29 +0000
Message-ID: <229.c11720606@nixpkgs.nixlore.dev>
In-Reply-To: <229@nixpkgs.nixlore.dev>
References: <229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229#issuecomment-11720606
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok. First, it seems that it works all the tests I've done.

How to use this... you can set up your nixpkgs platform attribute set to include "nixImpure = true". That translates to withNixImpure in stdenv, so that stdenv's setup.sh will include the source of /niximpure/impure.sh if it exists.

That sh script can set up DISTCC_HOSTS, and extend the PATH by a prefix; that should override the gcc/g++, ... This way distcc is used.
Similar for ccache.

It's up to any sysadmin whether to create that /niximpure/impure.sh, and create it properly. And decide whether the sysadmin wants it in chroot builds or not, in case of a nix-daemon, for example.

distcc can't work in a chroot (as it uses the network), but ccache can work fine; it only requires a directory read-writeable by the nixbld group.

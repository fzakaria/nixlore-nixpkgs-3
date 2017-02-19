From: "phi-gamma" <phi-gamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] afio: init at 2.5.1
Date: Sun, 19 Feb 2017 18:02:21 +0000
Message-ID: <22812.c280936081@nixpkgs.nixlore.dev>
In-Reply-To: <22812@nixpkgs.nixlore.dev>
References: <22812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22812#issuecomment-280936081
X-GitHub-Login: phi-gamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

2017-02-18 (Saturday), notifications@github.com (Joachim F.):

> joachifm requested changes on this pull request.

Thanks for the feedback.

> > @@ -0,0 +1,27 @@
> +{ stdenv, fetchurl } :
> +
> +stdenv.mkDerivation rec {
> +  version = "2.5.1";
> +  name = "afio";
> 
> The version needs to be a part of `name`, as in `name = "afio-${version}"`; the attribute itself currently holds no special meaning.

Fixed, see the revised version.

> > @@ -0,0 +1,33 @@
> +--- p1/Makefile.orig	2017-02-14 21:40:20.404249126 +0100
> 
> Is this your patch (i.e., no external source)?

It is.

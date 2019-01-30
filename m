From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] mautrix-telegram: init at 0.4.0.post1
Date: Wed, 30 Jan 2019 17:39:00 +0000
Message-ID: <54893.rc252362609@nixpkgs.nixlore.dev>
In-Reply-To: <54893.rc252035638@nixpkgs.nixlore.dev>
References: <54893@nixpkgs.nixlore.dev> <54893.rc252035638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54893#discussion_r252362609
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mautrix-telegram/default.nix b/pkgs/development/python-modules/mautrix-telegram/default.nix
> @@ -0,0 +1,51 @@
> +{ lib, stdenv, python3 }:
> +
> +let
> +
> +  localPython = python3.override {

> > the manual is suggesting that this is the preferred method when a python library is also a application
> 
> I'd say it's not actually a library, just a strange requirement of using alembic.
> What's your stance @worldofpeace?



I agree that this is an application and belongs in `all-packages.nix` and alembic just has this requirement.

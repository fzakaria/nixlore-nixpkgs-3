From: "jespino" <jespino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] [WIP] nixos-module: taiga (TaigaIO project management platform)
Date: Fri, 19 May 2017 10:50:10 +0000
Message-ID: <25744.rc117454716@nixpkgs.nixlore.dev>
In-Reply-To: <25744.rc116791068@nixpkgs.nixlore.dev>
References: <25744@nixpkgs.nixlore.dev> <25744.rc116791068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25744#discussion_r117454716
X-GitHub-Login: jespino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/taiga-back/taiga-back-setup.py b/pkgs/development/python-modules/taiga-back/taiga-back-setup.py
> @@ -0,0 +1,95 @@
> +#!/usr/bin/env python
> +# -*- coding: utf-8 -*-
> +
> +from setuptools import setup, find_packages
> +
> +setup(
> +    name = 'taiga-back',

We have no problem to include a setup.py inside the taiga-back repo, but we have to be sure that the requirements are managed correctly (currently we manage the requirements in the requirements.txt file) and we don't want to manage it in two places.

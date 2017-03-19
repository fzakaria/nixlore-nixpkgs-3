From: "butterflya" <butterflya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] debian-patches.sh: clean up maintainer script
Date: Sun, 19 Mar 2017 14:06:34 +0000
Message-ID: <23759.rc106807359@nixpkgs.nixlore.dev>
In-Reply-To: <23759.rc106787874@nixpkgs.nixlore.dev>
References: <23759@nixpkgs.nixlore.dev> <23759.rc106787874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23759#discussion_r106807359
X-GitHub-Login: butterflya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/maintainers/scripts/debian-patches.sh b/maintainers/scripts/debian-patches.sh
> @@ -1,17 +1,17 @@
> -#!/bin/sh
> +#!/usr/bin/env bash

The shell script uses features outside of POSIX sh. Specifically, these are bash features.

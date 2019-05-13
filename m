From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Mon, 13 May 2019 10:56:15 +0000
Message-ID: <61202.c491775599@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491775599
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Does this all seem reasonable?

The PR certainly goes into the right direction, i.e. I completely agree that having an utf8-capable default locale is the right choice. I hesitate to patch `glibc` for that. As @vcunat pointed out in 
https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491327245, it's probably possible to achieve similar benefits my providing the necessary settings in `stdenv` so that everything else just inherits them. I am not really against patch `glibc` either, though, because that approach fixes the issue in a very comprehensive fashion. If the `glibc` authors want to go in this direction themselves, too, then that's good enough for me.

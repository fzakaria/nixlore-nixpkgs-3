From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Fri, 10 May 2019 14:34:04 +0000
Message-ID: <61202.c491310748@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491310748
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't know, it seems scary to patch Glibc in this way. Does upstream have an opinion about this?

@edolstra Upstream ticket and discussions:

- https://sourceware.org/bugzilla/show_bug.cgi?id=17318
- https://sourceware.org/ml/libc-alpha/2015-02/msg00247.html
- https://sourceware.org/glibc/wiki/Proposals/C.UTF-8

It looks like it's part of the roadmap, just never been done? I can't find any distros that have done the switch for the default, though many provide C.UTF-8 in their glibc package (as we already do). It seems reasonable to me to enable UTF-8 by default, though.

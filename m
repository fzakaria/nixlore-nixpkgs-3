From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] glibc: add patch to use utf-8 when LANG is unset
Date: Mon, 13 May 2019 12:32:23 +0000
Message-ID: <61202.c491803194@nixpkgs.nixlore.dev>
In-Reply-To: <61202@nixpkgs.nixlore.dev>
References: <61202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61202#issuecomment-491803194
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there some larger distributions that use glibc's `C.UTF-8` *by default* now?  I'm not fundamentally against being the first, but it always brings inherent risks.  Enabling just in builds would be more under control, as we'd probably detect almost all problems in advance on Hydra.

A quick look into [a ticket](https://sourceware.org/bugzilla/show_bug.cgi?id=17318#c10) suggests that upstream haven't merged (non-default) support for `C.UTF-8` yet, and there are even some bugs in it (e.g. incorrect collation, and it's slow).

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chroot environments have no `/usr/bin/env`?
Date: Wed, 26 Aug 2015 12:36:37 +0000
Message-ID: <6227.c134987502@nixpkgs.nixlore.dev>
In-Reply-To: <6227@nixpkgs.nixlore.dev>
References: <6227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6227#issuecomment-134987502
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A very related question: I want to patch some scripts to pick up the interpreter from `$PATH` (TeX scripts for #287). From this it seems I have to make them depend on `${coreutils}/bin/env`; I'd like to avoid that. Do you know a way? I would just leave it with `/usr/bin/env`, but that wouldn't work for builds using TeX...

The reason is that I want to share about a gigabyte of paths among all platforms and stdenvs (by putting them into fixed-output derivations).

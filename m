From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Emacs package updates
Date: Sat, 16 Jan 2016 18:31:56 +0000
Message-ID: <12410.c172244204@nixpkgs.nixlore.dev>
In-Reply-To: <12410@nixpkgs.nixlore.dev>
References: <12410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12410#issuecomment-172244204
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The "not one file" is my concern as well.

> I can put them in one file, yes, but then I lose the ability to
> generate one package at a time. We would have to rely on Melpa for all
> our package curation.

I think this is okay, especially considering the ease with which one
could just copy the package expression to `emacs-packages.nix` in case
one is not okay with MELPA's decision on a particular package.

> Based on my experiments, I don't believe this
> impacts performance significantly, but I will put together a
> definitive benchmark to be certain.

Which only means you're running from an SSD or a high speed RAID. I'm
pretty sure that parsing fairly huge files into ASTs (with an efficient
memory allocator) and not evaluating those is much cheaper than walking
kernel and disk structures (especially when seeking is not cheap).

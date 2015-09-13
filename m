From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 13:33:00 +0000
Message-ID: <9840.c139873822@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139873822
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> OpenArena does work with my newly patched libGL, but bzflag and Red Eclipse do not. It's not clear to me where the difference is.

The difference is that OpenArena is compiled by the upstream project, but bzflag is compiled by Nixpkgs.

@vcunat I thought we should ping you on this because of the Mesa issue. It looks like the Nixpkgs Mesa's libGL is incompatible with proprietary drivers on non-NixOS systems. I think there must be a way to resolve this because it works on NixOS and the OpenArena upstream folks seem to have compiled a cross-system executable somehow, but I really don't know anything about Mesa.

From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] WIP/RFC: stdenv: deprecate passing a string for configureFlags
Date: Thu, 25 Aug 2016 21:34:22 +0000
Message-ID: <15799.c242548524@nixpkgs.nixlore.dev>
In-Reply-To: <15799@nixpkgs.nixlore.dev>
References: <15799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15799#issuecomment-242548524
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#### The general idea

When I think of it, most of list-type `mkDerivation` parameters would be simpler as bash arrays in the builder, and we've converted a few of them already. For a way of passing nix lists into bash arrays, both `\t` and `\n` seem significantly more reliable than spaces, so either is a good start IMHO and could improve later (`\1..\31` range is likely to be most useful).

(The attrsets [suggested in another PR](https://github.com/NixOS/nixpkgs/issues/17886) would best be converted to a list of strings in the nix language already.)

#### Transition period

To avoid necessity of converting every single package at once, `mkDerivation` could check whether it's a list and replace spaces by tabs directly if it's a plain string. Still, any part of this shouldn't be merged before 16.09 is branched. [As discussed elsewhere](https://github.com/NixOS/nixpkgs/issues/15357), warnings thrown in this way tend to reach unintended audience in most cases (users that just want some package installed).

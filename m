From: "silverhook" <silverhook@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Tue, 08 Dec 2015 20:19:14 +0000
Message-ID: <11557.c163004917@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163004917
X-GitHub-Login: silverhook
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I’m not a regular contributor, I will leave the concerns to others.

As a lawyer who’s day-to-day job is about Free Software licences, I confirm that  https://softwarefreedom.org/resources/2012/ManagingCopyrightInformation.html is a great guide for what we’re trying to solve here and apologise for not remembering to refer to it.

Personally, I think it’d be best to combine the hybrid system as described in the guide and enhance it with [SPDX](https://spdx.org/) as that is an emerging industry standard for copyright and licence information. If the info in Git is correct, creating an SPDX file to accompany the tarballs etc. should be possible to do automatically. It’s not required by law, but I expect it to become future best practice.

For the time being, I’d suggest that at least an up-to-date central list of authors (e.g. in `AUTHORS`) be kept and a reference to it in every header. Similar to what @eduarrrd suggested:

> Copyright 2003-2015 The NixOS Contributors See the AUTHORS file at the top-level directory of this distribution and at https://github.com/NixOS/nixpkgs/blob/master/AUTHORS

(once `AUTHORS` is created, of course)

On the other hand, “nixpkgs” is (just) a bunch of package install scripts, so in most cases there’s very few contributors to each file and typically a specific dev maintains a specific package/file for a longer time. In that case and depending on the project’s governance, it might be easier to just have a policy that whoever makes a bigger contribution to a nix package adds their name in the file’s copyright header. That’s how Gentoo does it and I think several other distros as well.

As for the issue that @edolstra raised that “NixOS Contributors” are not an entity – they don’t have to be. It’s a well defined group by a specific list in `AUTHORS` and that’s enough. It’s also every author’s right to be attributed with his full name or his nickname (usually referred to in law as “artist’s pseudonym”). On the other hand “NixOS Foundation” is an entity, so there is a possibility to do go the CLA/CAA way as well, if the community would prefer a centralisation of copyright in order to ease potential future re-licencing and similar issues.

As a side-note, I this this whole issue is bigger in every other NixOS repository than this one, where we’re only talking about nix expressions, which are not very likely to be used outside of NixOS. The other repos include code that is probably much more interesting for others to (re)use in their own projects. This shouldn’t be taken in the sense that we shouldn’t fix the copyright info in this repo!

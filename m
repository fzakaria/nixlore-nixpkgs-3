From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbox: Use python3 instead of python2
Date: Fri, 15 May 2020 22:22:25 +0000
Message-ID: <87846.c629529421@nixpkgs.nixlore.dev>
In-Reply-To: <87846@nixpkgs.nixlore.dev>
References: <87846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87846#issuecomment-629529421
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@veprbl I tried to implement your requested change but I ran into two problems

* The patch from the PR you linked doesn't apply to the tarball nixpkgs uses. I tried to switch over our `src` to pull from GitHub, but then we need an additional `./bootstrap` command, which doesn't seem to play nicely with the `autoreconfHook`?
* The PR patch includes a rename which doesn't work with fetchpatch (https://github.com/NixOS/nixpkgs/issues/32084). Indeed when I do a build with `-K` and look in the build dir, files are not correctly renamed. Note that we don't actually need the part of the patch that renames, since it's about using autoconf to set the Python shebangs, which we modify ourselves anyway.

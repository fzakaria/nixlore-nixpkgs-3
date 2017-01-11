From: "DavidEGrayson" <DavidEGrayson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add nix-prefetch-source
Date: Wed, 11 Jan 2017 15:35:55 +0000
Message-ID: <21734.c271900545@nixpkgs.nixlore.dev>
In-Reply-To: <21734@nixpkgs.nixlore.dev>
References: <21734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21734#issuecomment-271900545
X-GitHub-Login: DavidEGrayson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm going to step back from the current argument and just summarize some of the facts.

The [Nixpkgs manual] does not say anything about how to update Nix expressions, except in the "Standard meta attributes" section, it documents an `updateWalker` attribute.  This attribute has to do with the `update-walker.sh` script found under [pkgs/build-support/upstream-updater](https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support/upstream-updater).  This is shell script that seems to know how to update URLs to tarballs.  It works on the principle that next to `file.nix` we would have a `src-for-file.nix` that is a flat attribute set with string values.  It was written by @7c6f434c and there were some commits in it last year.  There are about 40 packages with an `updateWalker` attribute but strangely only 6 of packages have a file named `src-for-*.nix`.

The [Nixpkgs manual] has this guideline about package naming:

> If a package is not a release but a commit from a repository, then the version part of the name must be the date of that (fetched) commit. The date must be in "YYYY-MM-DD" format. Also append "unstable" to the name - e.g., "pkgname-unstable-2014-09-23".

The package naming guideline is disobeyed by a lot of packages.  There are only two packages that have "unstable" in the name.  Some packages from a commit don't have a date at all.  Some of them have different date formats (e.g. no dashes).  Some of them use commit hashes or commit numbers instead.

There are lots of fetching scripts in our [pkgs/build-support directory], but `update-walker.sh` is the only tool I know of in there that actually updates anything.  The other tools (like `nix-prefetch-git` and `nix-prefetch-url`) just download stuff, store it in the Nix store, and then print information about it to the standard output.  (Disclaimer: there are lots of tools in there I have not tried.)

The Python tool in this pull request, `nix-prefetch-source`, looks like it is structured to be a single tool that could update any kind of upstream source information.  This tool filters out the date information that it gets from the `nix-prefetch-git` script, so people who are using the tool would have a hard time obeying the package naming guideline I quoted above.

A Haskell tool is available that @expipiplus1 and I made: [update-nix-fetchgit], which also uses the `nix-prefetch-git` script but it is able to update `fetchgit` calls (and nearby `version` attributes that contain dates) in place.  We have not published version 1.0.0 yet because of compiler-compatibility issues with the Haskell libraries we depend on, and we probably only have a handful of users.

[Nixpkgs manual]: https://nixos.org/nixpkgs/manual/
[pkgs/build-support directory]: https://github.com/NixOS/nixpkgs/tree/master/pkgs/build-support
[update-nix-fetchgit]: https://github.com/expipiplus1/update-nix-fetchgit

From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Preview: Emacs enhancements
Date: Wed, 22 Apr 2015 12:56:26 +0000
Message-ID: <7431.c95163752@nixpkgs.nixlore.dev>
In-Reply-To: <7431@nixpkgs.nixlore.dev>
References: <7431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7431#issuecomment-95163752
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MELPA maintainer here. 

> I think using the MELPA recipes is not so bad. There seems to be a lot of duplication between MELPA and Marmalade.

Yes, MELPA is generally a superset of Marmalade, except for a few exceptions. The exceptions are split between packages which we declined on quality grounds, and ones which have been manually uploaded from a non-version-controlled source or a `make` result, such that MELPA can't host/build them.

> (ELPA is small and seems to keep old versions around indefinitely, so I don't think we should worry about that.) 

In case it's an issue, I should mention that we don't keep old versions currently. We'd like to start keeping just a few old versions.

> The reason that stable MELPA is so small seems to be mainly that unstable MELPA has many different plugins from emacswiki that don't have proper, stable versions. Some of the Marmalade packages on MELPA don't seem to have properly tagged Git repositories; I'm not sure what to do about that.

There's a MELPA issue somewhere for that: the right course of action is to chase up the upstream maintainers and get them to add tags.

There are also a few packages which are in SCM systems which MELPA Stable does not yet handle. For better or worse, we refuse to trust versions embedded in files, since they're simply unreliable. Emacswiki-hosted packages are unlikely to ever make it into MELPA Stable, for exactly that reason.

Overall, due to these issues, MELPA Stable is fairly hit-and-miss, since dependencies for a listed package can sometimes be completely missing. The MELPA maintainers don't use Stable ourselves, because MELPA itself is not at all unstable in practice, so Stable is there primarily by popular demand on an "as-is" basis. I think many MELPA Stable users also have MELPA enabled, so that they can explicitly install "stable" packages on a package-by-package basis, while still having all the dependencies available for installation.

> If users do want packages in Nixpkgs that aren't in MELPA, we can submit recipe PRs upstream. I don't have a problem being the Debian of Emacs packages! :)

Yes, please pass recipes on to us.

Regarding this effort in general (which I applaud!), I should point out that sometimes packages get removed from MELPA or even renamed. Not sure what impact that is likely to have on you. (Renaming is tracked via `:old-names` in the corresponding recipes.)

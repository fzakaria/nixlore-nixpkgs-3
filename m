From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to upgrade packages on ubuntu 16.04
Date: Thu, 23 Mar 2017 10:31:52 +0000
Message-ID: <24242.c288678031@nixpkgs.nixlore.dev>
In-Reply-To: <24242@nixpkgs.nixlore.dev>
References: <24242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24242#issuecomment-288678031
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is triggered by you setting `allowBroken = true` &ndash; bad `meta.platforms` is one way for packages to be considered broken.

Our "macport" version of emacs has name `emacs` and version `25.1-mac-6.1`, and that's a rather fragile setup by itself.  /cc maintainer @jwiegley.  Suggestion: if regular emacs doesn't make sense on Darwin, re-use the same attribute; otherwise use a different name, e.g. `emacs-mac`.

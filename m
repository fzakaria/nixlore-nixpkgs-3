From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setuptools-scm was unable to detect version
Date: Sun, 27 May 2018 13:06:29 +0000
Message-ID: <41136.c392329728@nixpkgs.nixlore.dev>
In-Reply-To: <41136@nixpkgs.nixlore.dev>
References: <41136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41136#issuecomment-392329728
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The version 2.1.0 is out https://github.com/pypa/setuptools_scm while nixpkgs contains 1.17.0. Any reason not to bump it ?

The bump will be hopefully be included in the next (automatic) update of the python package set. However, such an update only makes sense as soon the staging branch is merged into master.

> I tried replacing the url with the one given to no avail (with fetchgit and builtins.fetchGit)

You'll probably have to use `fetchgit` with `leaveDotGit = true`. But I'm wondering why you don't simply stick with `fetchPypi`.

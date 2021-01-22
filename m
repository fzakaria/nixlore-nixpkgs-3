From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [git] pick `ssh` from `$PATH` instead of hardcoding our own (less featureful) one
Date: Fri, 22 Jan 2021 22:54:39 +0000
Message-ID: <58132.c765731511@nixpkgs.nixlore.dev>
In-Reply-To: <58132@nixpkgs.nixlore.dev>
References: <58132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58132#issuecomment-765731511
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, so the default `ssh` binary that `git` from nixpkgs uses has less features than the one shipped with other distributions (no `GSSAPIAuthentication` support for example).

We hardcode this to the nixpkgs-provided `openssh` in `pkgs/applications/version-management/git-and-tools/git/./ssh-path.patch`. We might want to extend this patch to first try to pick `ssh` from `$PATH`, and only then fallback to our fallback `ssh` - or not hardcode it at all, but just rely on all fetchers providing some ssh in `$PATH`.

This might play well together with @arianvp's plans to make openssh in the fetchers more minimal (https://github.com/NixOS/nixpkgs/issues/106858#issuecomment-746275988) to make the build closure smaller.

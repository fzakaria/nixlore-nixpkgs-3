From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [git] pick `ssh` from `$PATH` instead of hardcoding our own (less featureful) one
Date: Tue, 09 Apr 2019 18:31:47 +0000
Message-ID: <58132.c481376385@nixpkgs.nixlore.dev>
In-Reply-To: <58132@nixpkgs.nixlore.dev>
References: <58132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58132#issuecomment-481376385
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git` calls `ssh` from nixpkgs:

https://github.com/NixOS/nixpkgs/blob/be1c03ddaf867e9a58499cd790d5cd72cffc6fca/pkgs/applications/version-management/git-and-tools/git/default.nix#L46..54

It might be the version of openssh passed in there doesn't support the `match final` syntax, I'm not sure.

Additionally GSSAPI support is disabled by default, you'd have override your `git` with `openssh` pointing to `openssh_gssapi`, which isn't really easy to do by just calling `nix-env -iA` in a non-NixOS environment.

You could try to point [`$GIT_SSH`](https://git-scm.com/book/en/v2/Git-Internals-Environment-Variables) to your Fedora 29 `ssh` command (`/usr/bin/ssh`?), this should work.

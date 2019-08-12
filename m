From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs infrastructure tracking issue
Date: Mon, 12 Aug 2019 20:08:44 +0000
Message-ID: <66303.c520575515@nixpkgs.nixlore.dev>
In-Reply-To: <66303@nixpkgs.nixlore.dev>
References: <66303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66303#issuecomment-520575515
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here's a weird one for you: I added `org-jira` to my config using `emacsWithPackages`, including `org` (which should pull from the Org repo). It is byte-compiled using `melpaBuild`, as are all packages in `melpa-packages.nix`.

Unfortunately, at runtime, `org-jira` breaks, because it's byte-compiled against the version of Org that is shipped with Emacs, and not the one I am bundling in the generated `site-lisp`. This is the issue showing the error, and the resolution (delete .elc files so it is recompiled when loaded): https://github.com/ahungry/org-jira/issues/163

So, to work around this, I override `org-jira` and explicitly add `org` to `packageRequires` in order to get it to load a recent Org and not the builtin version.

My questions, then, are:

1. Should these packages be declaring `org` in their `Package-Requires`? It is built-in, after all, but I suspect the Emacs packaging infrastructure assumes byte-compilation at runtime, and not the per-package byte-compilation stage performed by Nix.
2. Do we need to manually add builtin libraries to `packageRequires` in case they are also published to an ELPA repo, in order to avoid errors as a result of byte-compilation?
3. Could we implicitly add certain builtin libraries from the resolved package set to all packages, in case they are loaded during byte-compilation?
4. Is what we are doing correct at all? Should we defer byte-compilation to the `emacsWithPackages` builder itself, so it has a full `site-lisp` to resolve references during compilation?

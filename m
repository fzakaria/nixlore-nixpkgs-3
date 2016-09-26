From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Removing generated Emacs packages
Date: Mon, 26 Sep 2016 12:47:50 +0000
Message-ID: <18934.c249559786@nixpkgs.nixlore.dev>
In-Reply-To: <18934@nixpkgs.nixlore.dev>
References: <18934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18934#issuecomment-249559786
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peter Simons notifications@github.com writes:

> It is true that this case is rare. Nonetheless, these cases _do_ exist
> and I wonder what the recommended way of dealing with them could be. 

This is still an open issue, not solved by package.el nor by nix. For
packages where the binary is usually used standalone with emacs as an
optional interface, it's common to just ship the elisp with the
source distribution of the binary and put it in
`$out/share/emacs/site-lisp` (or similar).

sadly this isn't applicable for libraries with package.el dependencies.
The cleanest solution here would be to write the elisp in such a way
that it detects if it's missing dependencies and make it generate a
`user-error`.

I don't think that we should create our own package.el repository just
for packages with native dependencies. We need to keep in mind that we
want to have _less_ work in the end, not more :)

I don't think including _just_ the packages needed for all packages with
native deps is less work in the end, so we might as well keep all of
melpa-stable (or other repos).

My suggestion is: Simplify emacs2nix and teach it (to some degree) about
native dependencies. A simple json file with a mapping of package-name
-> [nix-attr-path, ...] should suffice here.

Another improvement would be to emit compacted JSON for the generated
emacs package set. This would minimize the differences in each commit.

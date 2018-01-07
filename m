From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pdf-tools doesn't build epdfinfo binary
Date: Sun, 07 Jan 2018 13:15:02 +0000
Message-ID: <33296.c355822103@nixpkgs.nixlore.dev>
In-Reply-To: <33296@nixpkgs.nixlore.dev>
References: <33296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33296#issuecomment-355822103
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So I use a different strategy; I'm not sure why it works and yours doesn't.

Reducing it to its bare minimum, I would summarize your strategy as:
```
nix-shell --packages 'emacsWithPackages (p: with p.melpaStablePackages; [pdf-tools])'
```
If you then do `cat $(which emacs)`, and do a `find` on the `$EMACSLOADPATH`, you won't find a `epdfinfo` binary (you will find its source, though).

However, for my own use, I maintain an overlay for my emacs stuff.  If I reduce it down to the simplest thing I can, I end up with the just slightly different:
```
nix-shell --packages 'emacsPackagesNg.emacsWithPackages (self: (with self; [pdf-tools]))'
```
and do the equivalent investigation, I've got a `epdfinfo` binary.

I just flat-out don't know the nix language (or the functions in question) well enough to understand the subtle difference here.  All I can tell you is that one works and the other doesn't.

@ttuegel I think you're the original author.  Do you perhaps have any insight?

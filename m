From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGitHub output changed -- cannot build lua-mode
Date: Mon, 28 Jan 2019 01:35:15 +0000
Message-ID: <54641.c457974353@nixpkgs.nixlore.dev>
In-Reply-To: <54641@nixpkgs.nixlore.dev>
References: <54641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54641#issuecomment-457974353
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's really weird. One might think that [emacs2nix](https://github.com/ttuegel/emacs2nix) could be at fault here, so I tried to check this by verifying the hashes of all emacs packages, hoping to find a couple more where this would happen. So here's the results:

On bf041c3f1d5e63e27b531faf69244fe99fcfd6c1, out of the 4236 attributes in `emacsPackagesNg` where `src` is not `null`:
- 7 of them have a hash mismatch:
  - **lua-mode, url: https://github.com/immerrr/lua-mode/archive/99312b8d6c500ba3067da6d81efcfbbea05a1cbd.tar.gz**
  - filesets-plus, url: https://www.emacswiki.org/emacs/download/filesets%2b.el
  - header2, url: https://www.emacswiki.org/emacs/download/header2.el
  - hexrgb, url: https://www.emacswiki.org/emacs/download/hexrgb.el
  - lib-requires, url: https://www.emacswiki.org/emacs/download/lib-requires.el
  - thingatpt-plus, url: https://www.emacswiki.org/emacs/download/thingatpt+.el
  - yaoddmuse, url: http://emacswiki.org/emacs/download/yaoddmuse.el
- 2 of them give a 404:
  - tern-django
  - flycheck-purescript

The emacswiki ones make sense, they don't seem to use persistent urls. But out of the almost 4000 github sources for these packages, only `lua-mode` has a hash mismatch! Even though we explicitly requested a specific git hash.

So, either
- emacs2nix has a bug (or `nix-prefetch-url`, which is what it uses to get the hashes for GitHub), but considering above, this is unlikely
- GitHub has a bug, in that it either
  - served the wrong git version at some point (even though we explicitly requested a specific revision, which should give us the same hash everytime)
  - served a tarball for the same git revision that had some files different (maybe just an execute bit)
- Nix' tarball unpacker has a bug, in that it doesn't properly normalize all files in the tarball (GitHub server tarballs with different hashes, but the unpacked files should always be the same)

All of those are very unlikely unfortunately..

I think the best thing to do for now is:
- Do a quick check of lua-mode's source code before fixing the hash, just to be sure
- Open an issue in lua-mode, asking if they noticed anything suspicious recently
- If that doesn't reveal anything, ask GitHub support for whether they have some more info on this

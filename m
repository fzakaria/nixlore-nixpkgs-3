From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Deprecate lesstif: port motif to darwin and switch texlive to motif
Date: Mon, 01 Aug 2016 10:16:46 +0000
Message-ID: <17359.c236543145@nixpkgs.nixlore.dev>
In-Reply-To: <17359@nixpkgs.nixlore.dev>
References: <17359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17359#issuecomment-236543145
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's not deprecated. texLive refers to texlive. Do the following:
1. `git grep lesstif`: Shows only _pkgs/tools/typesetting/tex/texlive-new/bin.nix_ _pkgs/tools/typesetting/tex/texlive/default.nix_ are left.
2. `git grep tools/typesetting/tex/texlive`: shows how texLive relates to texlive.

There's also texlive-new which represents the current texlive as opposed to the stable derivation. 

Regardless, at this point we actually shouldn't be doing it ourselves. Once your darwin motif PR gets committed, I'll CC the texlive maintainers and have them make the switch themselves.

Edit: err

From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.34
Date: Mon, 16 Sep 2019 05:07:04 +0000
Message-ID: <68608.c531642640@nixpkgs.nixlore.dev>
In-Reply-To: <68608@nixpkgs.nixlore.dev>
References: <68608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68608#issuecomment-531642640
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible you could try with the commits from #68492 @hedning?

Yeah, can give it a go

Seahorse doesn't [build with the new libsecret](https://gitlab.gnome.org/GNOME/seahorse/issues/242) btw.

> Relevant?

Yeah, testing this in a few configurations:
- starting gdm on tty1 and waiting for tty1 works, apart from nixos-rebuild switching (which might be unrelated https://github.com/NixOS/nixpkgs/issues/44344)
- starting gdm on tty7 and waiting for tty1 also works for some reason, but it broke gnome-shell after switching to a console and back (no idea if that's reproducible)
- starting gdm on tt7 and waiting on tty7 results in a tty jump when the gnome-session starts.

I'd say we should go for tty1 and declare the conflict (as upstream does), though I guess we should look out for the rebuild issue: https://github.com/NixOS/nixpkgs/issues/21439 https://github.com/NixOS/nixpkgs/commit/4a180dac60e066f52268b69820bafa89dc4ba0d3 https://github.com/NixOS/nixpkgs/commit/c46d4dab967572be809f302aef36ed07d4976492

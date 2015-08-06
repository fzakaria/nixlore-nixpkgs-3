From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pysolfc
Date: Thu, 06 Aug 2015 11:20:05 +0000
Message-ID: <9109.c128331649@nixpkgs.nixlore.dev>
In-Reply-To: <9109@nixpkgs.nixlore.dev>
References: <9109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9109#issuecomment-128331649
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome :+1: 

A fast, not so unrelated, question:

When I was building freecell-solver, I did it in a top-down manner: I write an expression for freecell-solver, and running nix-shell I find it needed the other libraries. 
First, it complained about libtap; then I write libtap.
Second, it complained about Games-Solitary-Verify; then I write it;
Third, Games-... complained about MooX::late; then I write it;
Finally, I got freecell-solver running.

I build 4 softwares, then I need 4 commits. There is some easy way to do it? 
My way was very ad hoc: I just "ripped off" the modifications (`mv modified-files /tmp/placeholder`) and added them to nixpkgs tree, once at a time: "add MooX::late, commit; add Games, commit; add libtap, change top-level, commit; add freecell-solver, change top-level, commit".

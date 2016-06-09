From: "thufschmitt" <thufschmitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OCaml findlib doesn't install topfind
Date: Thu, 09 Jun 2016 09:36:15 +0000
Message-ID: <16085.c224846362@nixpkgs.nixlore.dev>
In-Reply-To: <16085@nixpkgs.nixlore.dev>
References: <16085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16085#issuecomment-224846362
X-GitHub-Login: thufschmitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use utop, it shouldn't be a problem since it does its own initialization of findlib, so you don't need the `#use "topfind";;` line.

For the stock toplevel, this error seems normal to me according to the package description -- topfind is installed by default in the same directory as ocaml, but as it isn't possible with nix, the patch makes it installed aside findlib, and the toplevel can't find it.
I think the simplest workaround would be to create a wrapper for ocaml which searches for a topfind file in the correct directory.

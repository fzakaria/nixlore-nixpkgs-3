From: "xplat" <xplat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] findlib: make scripts using `#use "topfind"` work
Date: Tue, 04 Sep 2018 18:24:02 +0000
Message-ID: <45799.c418469713@nixpkgs.nixlore.dev>
In-Reply-To: <45799@nixpkgs.nixlore.dev>
References: <45799@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45799#issuecomment-418469713
X-GitHub-Login: xplat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly i'm not too against that idea.  Another alternative would be to have a wrapper of `ocaml` in findlib, but that runs into PATH ordering issues; another yet is to have a wrapper in `ocaml` itself that lets setup hooks add options, like the C compilers use.  Unfortunately the way ocaml handles include path options makes that one needlessly difficult in some ways...

I really only want these scripts to work out of the box, I am not wedded to this method.

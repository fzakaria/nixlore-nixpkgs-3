From: "maggesi" <maggesi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Ocaml oasis
Date: Fri, 07 Mar 2014 17:42:37 +0000
Message-ID: <1643.c37048208@nixpkgs.nixlore.dev>
In-Reply-To: <1643@nixpkgs.nixlore.dev>
References: <1643@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1643#issuecomment-37048208
X-GitHub-Login: maggesi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, it works only for OCaml 4.

However it should not break existing packages (to my knowledge) since every package should fall in one of the two categories:
-  compile with OCaml 4;
-  be independent with respect to this update.

Supporting OCaml 3 requires more work and forces us to keep old and new versions of several packages.

It seem to me that it is already quite difficult to guarantee a decent support for the current mainstream version of OCaml with the available manpower.  OCaml 3 is three years old already and OCaml 4 is stable since 2012.  In my opinion it would be better to invest our energy to give a good support of OCaml 4 than trying to maintain two both versions.

But of course it is a personal view.

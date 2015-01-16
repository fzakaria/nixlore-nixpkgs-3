From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod shouldn't pull in emacs by default
Date: Fri, 16 Jan 2015 22:48:38 +0000
Message-ID: <4561.c70335387@nixpkgs.nixlore.dev>
In-Reply-To: <4561@nixpkgs.nixlore.dev>
References: <4561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4561#issuecomment-70335387
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cocreature

> If the elisp files are preserved anyway, don't you think they should be put in $out/share/emacs/site-lisp so that it can be easily loaded instead of having them in some weird place where you need to search for?

Yes, that's fine with me. 

@bluescreen303 Peter is correct in that build dependencies matter: if I update, say, `Agda` against master, why should I have to rebuild emacs at the same time: in the future I hope to use `Agda` outside of emacs (unthinkable, I know) so I shouldn't have to pull it in. Same with `ghc-mod`: people already use `ghc-mod` with vim so they shouldn't be forced to get fresh emacs too.

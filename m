From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [question] emacs+nix as self-contained?
Date: Tue, 29 Sep 2015 15:56:12 +0000
Message-ID: <10072.c144102164@nixpkgs.nixlore.dev>
In-Reply-To: <10072@nixpkgs.nixlore.dev>
References: <10072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10072#issuecomment-144102164
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Simplified question: How do you make your emacs aware of everything it needs (including `xyz` language's libraries format) for every bits and pieces (emacs's modes) to work?

Beginning of answer: it was suggested to me on irc to me that it was a matter of packaging... 
What I understood is if a mode do not install its deps, the packaging needs to be fixed to install it (which totally makes sense).
And reversely, if a binary which contains *.el files do not install rightly the .el, it needs also fixing (also makes sense).

Theoretically ok.
But practically, how do we do this without overriding the emacs derivation?

Given an example, a python-mode (again with python sorry) ABC which depends on a python library XYZ, how can i package this and make emacs aware that it needs some boosted PYTHONPATH pointing to XYZ?

Is this possible or should i do some elisp to make it ok? 
(i know how to do it in elisp but again, i'd prefer declarative definition in config.nix).

Thanks for your time.

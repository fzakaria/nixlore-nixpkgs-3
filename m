From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vacuum-graphviz does not expose necessary runtime deps
Date: Sat, 25 Oct 2014 13:34:06 +0000
Message-ID: <3957.c60483043@nixpkgs.nixlore.dev>
In-Reply-To: <3957@nixpkgs.nixlore.dev>
References: <3957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3957#issuecomment-60483043
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should aim to provide a working package out of the box, just like we pull in system libs for other things that require them, even though they might not be strictly necessary to get the package to compile. `vacuum-graphviz` is pretty useless without `dot` available and it not working surprised me.

Not sure how to fix it myself however. If `propagatedUserEnvPkgs` works here then it might be good to go with that.

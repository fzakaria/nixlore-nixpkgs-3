From: "corps" <corps@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: some packages don't propagate `python` causing "nix-shell -p" to fail
Date: Wed, 21 Sep 2016 00:23:33 +0000
Message-ID: <17679.c248475481@nixpkgs.nixlore.dev>
In-Reply-To: <17679@nixpkgs.nixlore.dev>
References: <17679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17679#issuecomment-248475481
X-GitHub-Login: corps
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra While that is true, it's no more annoying than a shell with -p python pythonPackages.A working one day, but then failing another day when pythonPackages.A also needs libY as a runtime dependency (assuming that propagatedBuildInputs is not used).  Needing to propagate runtime dependencies is an expected cost for an interpretive programming model.  If either approach is going to lead to potential pains, why not take the more "intuitive" approach? (installed pythonPackages set up the environment to be run "as is").

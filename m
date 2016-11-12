From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aspcud: fix by updating the dependencies
Date: Sat, 12 Nov 2016 12:35:14 +0000
Message-ID: <20086.c260119680@nixpkgs.nixlore.dev>
In-Reply-To: <20086@nixpkgs.nixlore.dev>
References: <20086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20086#issuecomment-260119680
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@hakuch If you revert, make sure to fix at the same time the building problem that this PR was supposed to solve (#19950).
I don't have any knowledge about CUDF-solvers, thus I can't really investigate the problem that @sternenseemann is having.
My feeling is that while clingo is being maintained, aspcud isn't and it's a bit unfortunate to have to rely on an unmaintained program. The second alternative proposed by Opam is packup. We might have more luck with it but it does not look maintained either.
Maybe contacting the potassco project (developers of gringo/clingo/aspcud) or the opam team could be useful to get a better understanding of what's going on.
Then when we look at [this page](http://opam.ocaml.org/doc/Specifying_Solver_Preferences.html#Yestherearedifferentversionsoftheuserpreferencelanguage), we actually understand that all these solvers were intensively developed between 2010 and 2012, less so since then.

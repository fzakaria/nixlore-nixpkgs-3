From: "blaggacao" <blaggacao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Relax code style checks in python testing driver's testScripts's
Date: Sat, 01 May 2021 16:51:39 +0000
Message-ID: <72964.c830660894@nixpkgs.nixlore.dev>
In-Reply-To: <72964@nixpkgs.nixlore.dev>
References: <72964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72964#issuecomment-830660894
X-GitHub-Login: blaggacao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Updated my post above, thanks for requesting clarification :heart:

@jtojnar 
> There was also a suggestion to patch the line length check out (or setting it to infinity or something).

I think the one individual preference that at first appears to be offset (by the categories of reasoning in pareto-efficiency terms) through removing black all together is a check for actual code validity.

However that would later be catched by the python interpreter in a much more explicit way I guess?

```
Traceback...
```

Vs

```
Oh No! :brokenheartemjoi: 1 file would be reformatted
```

Note in the second example it doesn't even mention it's black who's talking. Nor give any additional context. Really confusing / bad UX. I litterally had to search the internet (sic!) for the phrase segment ("file would be reformatted"), which happened to be sufficiently unique to have a hit within the black codebase. Then I searched the testing subtree of nixpkgs/nixos for `black` and only then did I understand the context. Before that, I was completely mislead / left stranded.

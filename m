From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] [RFC] Declarative wrappers
Date: Fri, 17 Apr 2020 06:10:28 +0000
Message-ID: <85103.c615062451@nixpkgs.nixlore.dev>
In-Reply-To: <85103@nixpkgs.nixlore.dev>
References: <85103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85103#issuecomment-615062451
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the conclusion is basically that we should not use environment variables to glue things together when possible.

Right. Use variables when there is no other solution, but delay the creation of them as long as possible because ideally we use a different solution. Wrappers really are the last resort.

> Environment variables are inherited, and we don't control this inheritance. That creates unwanted effects when calling subprocesses that should not inherit them (i.e. python2 package calls python3 package).

`python.buildEnv` works around this because our Python builds are patched for this specific variable that we use. But as can be seen in this function, there is more than just `NIX_PYTHONPATH`.

@doronbehar I like the way you're taking this, but there is more to it. Nobody really has the overview what is needed and what works and what not. That means we should also take it one step at a time. Try to have a solution that covers most/all cases, but don't necessarily convert everything right away until it has been (thoroughly) tested. The way things work now has grown over the years. It may not always work, but there are typically reasons for the way it is now.

Recently we started adding more tests to Python for these kind of things, this is needed elsewhere too, especially with a big change like this.

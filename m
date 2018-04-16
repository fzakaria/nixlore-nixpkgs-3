From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clarify dependency declaration in manual
Date: Mon, 16 Apr 2018 05:19:29 +0000
Message-ID: <38760.c381482541@nixpkgs.nixlore.dev>
In-Reply-To: <38760@nixpkgs.nixlore.dev>
References: <38760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38760#issuecomment-381482541
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

HI @davidak, a few things

First, the dependencies we have really are all necessary. When working on cross compilation, I only begrudgingly added more kinds of dependencies. The slides from the latter half of the "Haskell in your pocket" at https://ste.la/ go over my previous attempts and what what wrong. The short answer is they are needed for cross compilers which insist on building libraries at the same time (i.e. same derivation) as the compiler itself. I hope to make all the compilers *I* use not do this, but I don't believe it is feasible any time to fix them all upstream, so this machinery will remain needed.

Second, FWIW the 12 types aren't arbitrary things, but all possible combinations given a few rules. The first and most readily apparent is everything as propagated and non-propagated variants. The second is dependencies are in the form `deps{Build,Host,Target}{Build,Host,Target}`. (As is in the manual, `buildInputs` is `depsHostTarget` and `nativeBuildInputs` is `depsBuildHost`, but for back compat.) The third is the first `{Build,Host,Target}` is `<=` the second `{Build,Host,Target}` (in the given ordering). Together, those yield 12 combinations. I wish I could use structure rather than names to make clear this is combinatorial complexity, rather ad-hoc complexity, which I do believe is the less bad of the two.

Third, is your basic concern and clarity points to a fundamental tension in how the manual is written and who its audience is. We need a complete and authoritative description of the entire public interface of nixpkgs. This is a "flat" document in that all details are given equal weight regardless of importance, so anything can be found with the same effort no matter how obscure. We also need tutorials like Nix Pills which are narrative, freely omit details, and the least confusing. In between we have FAQs, cook-books, etc, which aren't so narrative as to be difficult to use as a reference, but don't hammer the reader with irrelevant minutiae.

As the author of this big refactor for seamless cross compilation, I prioritized writing the first. Much of what I wrote only I knew, so I wanted to make sure to right it all down lest the knowledge be lost; whereas one can conceivably distill a complete reference into a tutorial, the other direction is impossible without original research. But yes, I'd be happy to help with the other forms of documentation too, and we should somewhere also discuss whether a single manual can accommodate all these needs, different documents are needed.

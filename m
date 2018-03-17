From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sat, 17 Mar 2018 00:03:43 +0000
Message-ID: <36842.c373876012@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373876012
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra This is the first step towards revising the nixpkgs/nixos testing infrastructure, making tests more lightweight where possible and integrating some of the ideas from my talk at nixcon last year. I’m grateful that @7c6f434c started writing some tests that we can iterate on.



> Duplicating the VM testing infrastructure in a crappy language (bash) that's significantly worse to maintain or write correct code in than Perl doesn't seem like a good idea to me.

I have to agree with you, but instead of moving to embedding another (more high-level) scripting language, I’d go towards a declarative DSL in nix that can be “compiled down” to imperative testing code, making the choice of implementation language secondary.



> Package tests should be kept close to the Nix expression for the package. I would expect the coreutils tests to live in pkgs/tools/misc/coreutils.

We talked about the pros and cons extensively in `#nixos-dev` and arrived at the following strategy:

* package tests go into `nixpkgs/tests`, VM tests go into `nixpkgs/nixos/tests`
* every test is put into one big `pkgs.tests` attribute set, with test derivations at the leaves
* tests can be annotated with runtime requirement information, VM tests get a tag `"vm-test"`
* each package gets an attrset `meta.tests` where it links to tests that should be run when that package changes; package tests as well as VM tests (and possible other kinds of tests in the future)
* CI tools like ofborg can evaluate that attrset, automatically running all relevant tests for all derivations changed by a pull request

What do you think?

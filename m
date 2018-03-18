From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Sun, 18 Mar 2018 06:47:30 +0000
Message-ID: <36842.c373976675@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373976675
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this dual approach is parallelled in e.g. JS projects, where unit tests use
one very nimble test runner and integration tests use a heavy headless
browser with tests specified in different ways.

Just pointing out that elsewhere this is accepted practice.

On Sat, Mar 17, 2018, 1:03 AM Profpatsch, <notifications@github.com> wrote:

> @edolstra <https://github.com/edolstra> This is the first step towards
> revising the nixpkgs/nixos testing infrastructure, making tests more
> lightweight where possible and integrating some of the ideas from my talk
> at nixcon last year. I’m grateful that @7c6f434c
> <https://github.com/7c6f434c> started writing some tests that we can
> iterate on.
>
> Duplicating the VM testing infrastructure in a crappy language (bash)
> that's significantly worse to maintain or write correct code in than Perl
> doesn't seem like a good idea to me.
>
> I have to agree with you, but instead of moving to embedding another (more
> high-level) scripting language, I’d go towards a declarative DSL in nix
> that can be “compiled down” to imperative testing code, making the choice
> of implementation language secondary.
>
> Package tests should be kept close to the Nix expression for the package.
> I would expect the coreutils tests to live in pkgs/tools/misc/coreutils.
>
> We talked about the pros and cons extensively in #nix-dev and arrived at
> the following strategy:
>
>    - package tests go into nixpkgs/tests, VM tests go into
>    nixpkgs/nixos/tests
>    - every test is put into one big pkgs.tests attribute set, with test
>    derivations at the leaves
>    - tests can be annotated with runtime requirement information, VM
>    tests get a tag "vm-test"
>    - each package gets an attrset meta.tests where it links to tests that
>    should be run when that package changes; package tests as well as VM tests
>    (and possible other kinds of tests in the future)
>    - CI tools like ofborg can evaluate that attrset, automatically
>    running all relevant tests for all derivations changed by a pull request
>
> What do you think?
>
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373876012>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AADWllWDqXwcDA5vPTtMS1bmQw-MRMLRks5tfFLggaJpZM4Sl-Ys>
> .
>

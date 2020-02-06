From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests: Reraise exceptions in subtests so they stop the test
Date: Thu, 06 Feb 2020 11:38:13 +0000
Message-ID: <79328.c582865063@nixpkgs.nixlore.dev>
In-Reply-To: <79328@nixpkgs.nixlore.dev>
References: <79328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79328#issuecomment-582865063
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This basically depends on whether we want to use subtests to describe individual independent things / testcases on machines that don't necessarily depend on each other (A), or just use them as a way to group / give a heading to a bunch of statements (B).

It generally makes sense to enable the user to decide which things should make tests fail and which should not.

> The current behaviour (both in python and perl) is to add the an error message to `failed_tests`, but keep going with the next one if I'm not mistaken (cc @globin #74089), which assumes (A)

True, but i observed this behavior to do no good in the many many tests that i have ported.

> However, I think we mostly do B in many tests, even though we probably shouldn't. WDYT?

The vast majority of tests that i have seen assumes behavior B. Behavior B is also a good default setting in my opinion.

We could longterm give users some wrapper that is similar to `subtest` but that is explicit in isolating exceptions from the code outside so users can kind of add an error summary.
Such summary as "the following subtests failed" is not helpful in many tests, because the failing subtests were collected, but then the whole test times out after some steps did not work that would have been prerequisites to following steps.

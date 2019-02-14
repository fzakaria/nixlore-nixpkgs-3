From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Behavior of broken Sage package is confusing.
Date: Thu, 14 Feb 2019 18:20:13 +0000
Message-ID: <55648.c463734565@nixpkgs.nixlore.dev>
In-Reply-To: <55648@nixpkgs.nixlore.dev>
References: <55648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55648#issuecomment-463734565
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems like it is at least partly on sage. We shouldn't be forcing everyone to run tests that last this long. I would say that about 15 minutes should be the upper bound for a test.

It's also a little weird to put the tests in a separate derivation. Usually these are put in the checkPhase of the derivation it's testing. I know there are some proposals to run these in a separate derivation, but even then I think we want it contained within the checkPhase of the derivation. Otherwise it's not clear what the test is actually testing (and has the weird "fake" phases in the ceck derivation).

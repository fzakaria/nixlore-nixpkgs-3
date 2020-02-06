From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests: Reraise exceptions in subtests so they stop the test
Date: Thu, 06 Feb 2020 11:07:16 +0000
Message-ID: <79328.c582853489@nixpkgs.nixlore.dev>
In-Reply-To: <79328@nixpkgs.nixlore.dev>
References: <79328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79328#issuecomment-582853489
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This basically depends on whether we want to use subtests to describe individual independent things / testcases on machines that don't necessarily depend on each other (A), or just use them as a way to group / give a heading to a bunch of statements (B).

The current behaviour (both in python and perl) is to add the an error message to `failed_tests`, but keep going with the next one if I'm not mistaken (cc @globin https://github.com/NixOS/nixpkgs/pull/74089), which assumes (A)

However, I think we mostly do B in many tests, even though we probably shouldn't. WDYT?

I don't think we should change semantics here with the perl driver still around.

From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sun, 22 Jul 2018 02:39:23 +0000
Message-ID: <43833.c406836859@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-406836859
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW these days I do the vast majority of musl-based work using musl-native, it makes it a lot simpler to separate out what's because of using musl vs what's a cross-compilation problem.

I'd love to have many more tests for all of this-- honestly I probably would have introduced quite a bit of testing for these things but I was concerned about it not being the preferred use of the shared builder resources.  Especially because the magic of Nix makes it all too easy to generate tests for the cross-product of every option :D :P.  This was one of the concerns folks rightfully expressed on the musl RFC/discussion.

A targeted test-case for this shouldn't be hard-- I think what's holding things back there is largely a consensus on the testing proposal (proposals?) that have been given lots of love but held back for various reasons.  That is to say, I think a number of people would love to add tests for this and many other things but we need
a) structure! Where are they put, who maintains the testing infra (fighting constant redesign and providing a clear vision/answer for what/how/why)
b) decision/statement on how resources can/should be committed to these sorts of builds/testing.

Just some thoughts :).

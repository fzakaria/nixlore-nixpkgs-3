From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sat, 04 Aug 2018 12:54:32 +0000
Message-ID: <44439.c410447611@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-410447611
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We (though I don’t remember who besides me) already had a type cobbled together that these tests should have:
https://github.com/Profpatsch/nixpkgs/commit/d74203a73651d2d404a4da5ae9b0bf87d5d4218d#diff-096a3f0fd04e519accb1cde6c483e72bR179

In plain words, `tests` should be an attribute set in meta that contains tests, where a test is a derivation that has a passthrough boolean field `isVmTest` (this way test runners are able to filter). That’s just a first idea of course.

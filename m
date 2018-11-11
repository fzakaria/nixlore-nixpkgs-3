From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RFC] Use `meta.tests` to link from packages to the tests that test them
Date: Sun, 11 Nov 2018 10:03:19 +0000
Message-ID: <44439.c437657210@nixpkgs.nixlore.dev>
In-Reply-To: <44439@nixpkgs.nixlore.dev>
References: <44439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44439#issuecomment-437657210
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer Yes, that's the idea, along with having ofborg automatically build these :) Do you think [here](https://github.com/Ekleog/nixpkgs/blob/02e1f00ffdd0c1a74fbc0be5f314b8921b0c9165/doc/meta.xml#L253-L280) would be a good place to add this `nix-build` command?

@FRidh Where are you seeing that? I've noticed ofborg complain about [missing attributes](https://gist.github.com/GrahamcOfBorg/7e191b96cdb9c1bfe66e8abcdf594bfa) (for tests that don't exist in the system, though I don't know whether we actually have those in practice and I hit this only when trying to fix the cross-compilation story), but can't find where this happens for `'tests'`, and it should be taken care of by [this part of the PR](https://github.com/NixOS/nixpkgs/pull/44439/files#diff-096a3f0fd04e519accb1cde6c483e72bR169) :/

From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [RFC] nixpkgs/tests: create nixos-independent PoC tests
Date: Fri, 16 Mar 2018 14:59:47 +0000
Message-ID: <36842.c373739972@nixpkgs.nixlore.dev>
In-Reply-To: <36842@nixpkgs.nixlore.dev>
References: <36842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36842#issuecomment-373739972
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to complete @7c6f434c's comment, in my understanding what this testing infrastructure does is centralize tests that span multiple packages in a single place, so that multiple packages can link to it.

For example, with this testing infrastructure, it'd be possible to just add a “Zathura opens XeLaTeX output correctly” in the `tests/` directory, and then point the `zathura` and `xelatex` packages to this tests, through eg. a `meta.tests` attribute (or any other means deemed reasonable).

This is in my mind not a replacement of NixOS tests, nor a replacement of package-tests, just a way to centralize package tests (currently written in bash), give helpers for them, and make it possible to point to them from multiple packages. This way, it actually deduplicates code and allows more bugs to be found by automatic minimal testing of incoming PRs.

(Also, I don't think the language should be an important factor right now, as it's been explicit that all implementation details will likely change based on the issues encountered by early adopters. Switching the language used to write those tests from bash to python, perl or assembly shouldn't be a big issue, imo, as breaking new tests written within this infrastructure is not worse than not having them in the first place)

From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Don't overspecify the julia version
Date: Mon, 19 Jan 2015 06:58:31 +0000
Message-ID: <5842.c70453044@nixpkgs.nixlore.dev>
In-Reply-To: <5842@nixpkgs.nixlore.dev>
References: <5842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5842#issuecomment-70453044
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What exactly do you mean by the build system not changing between patchlevel releases?  For instance, there was recently a migration to using libgit2 which introduced a dependency on cmake, but this was only done on master (which will become the 0.4 branch).  In general the release-0.3 branch is for bug fixes only, not new features.

It is a definite thing that we need to update dependencies. I think, but
maybe it was minor-version release, there were moments where not 
updating some things about dependency handling correctly lead to build
success with more broken features than before the update (I failed to
ensure that all Julia features work in NixPkgs version)

Currently, I don't understand which parts of testsuite can be made to
work, so I cannot just trust tests.

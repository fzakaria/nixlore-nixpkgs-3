From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of sha1 for fixed-output derivations in nixpkgs
Date: Wed, 08 Jan 2020 11:14:12 +0000
Message-ID: <77238.c572004024@nixpkgs.nixlore.dev>
In-Reply-To: <77238@nixpkgs.nixlore.dev>
References: <77238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77238#issuecomment-572004024
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`git grep -l -E '(^| )sha1\> *= *'` should catch less false positives, I believe.

Once we clean up all the generators, we can rerun with `\<sha1\> *=` as a safety check.

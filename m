From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_ENFORCE_PURITY breaks `ekam` in hard to diagnose ways
Date: Mon, 29 Feb 2016 11:21:00 +0000
Message-ID: <13532.c190162542@nixpkgs.nixlore.dev>
In-Reply-To: <13532@nixpkgs.nixlore.dev>
References: <13532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13532#issuecomment-190162542
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think we should make the heuristic even wilder than it is now

Fair point :)

> For checking "booleans" in bash we use test -n and test -z

That doesn't seem to be the case consistently (all checks for `NIX_ENFORCE_PURITY` are comparing to "1", not `-n`. But you're right, empty string is a much more falsy value ;)

Anyway, I've had a crack at only exporting $NIX_ENFORCE_PURITY when it's not yet set, see #13570

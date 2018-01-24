From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc fails to build on release-17.09
Date: Wed, 24 Jan 2018 11:02:17 +0000
Message-ID: <34189.c360096173@nixpkgs.nixlore.dev>
In-Reply-To: <34189@nixpkgs.nixlore.dev>
References: <34189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34189#issuecomment-360096173
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, I can report, that the `glibc` patch didn't solve the failing `rustc` test by itself. This is how I applied the patch: fe1f794ad5a679466247274e1cd54c50184a5081

Adapting the test worked; at least `rustc` build successfully. I just recognized, that my patch to `rustc` doesn't let much assertions in there. So maybe it wil be smarter to just use the #34205 approach (which disables that test iirc).

Anyway, I wil create a PR, so people can choose.

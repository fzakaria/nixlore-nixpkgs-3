From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: use $NIX_BUILD_CORES for each of the crates
Date: Wed, 27 Mar 2019 19:54:21 +0000
Message-ID: <57936.c477323100@nixpkgs.nixlore.dev>
In-Reply-To: <57936@nixpkgs.nixlore.dev>
References: <57936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57936#issuecomment-477323100
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That is why I am using `$NIX_BUILD_CORES` since that is what we use everywhere else. It comes with the same issues of oversubscribing cores - if that is what the admin configured.

Having used that on a few projects now it seems to just do what is expected. Us up to `$NIX_BUILD_CORES` cores at a time (per rustc invocation).

My concerns (and thus asking you) were if there was some build breakage that you initially observed that would be a blocker for this.

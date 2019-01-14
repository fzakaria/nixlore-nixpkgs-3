From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fake hashes
Date: Mon, 14 Jan 2019 20:05:09 +0000
Message-ID: <53754.c454142752@nixpkgs.nixlore.dev>
In-Reply-To: <53754@nixpkgs.nixlore.dev>
References: <53754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53754#issuecomment-454142752
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Don't see any. I imagine only a situation, when system hadn't been updated for ages, and all certificates invalidated. Trying to upgrade stuff in this scenario may not work (but should work with current solution).

This is why a global switch to skip validation is useful; but I am not sure anything beyond a config option is needed for this case (it's not like we want to encourage this use case…)

>Even if it is done, not every url is `https`, so fake-hash method usage still is insecure when applied blindly.

Well, even nix-prefetch-url on https URLs doesn't catch all the most likely attacks (starting with a server compromise).

And with http nothing convenient can do even as much verification.

I don't think we can solve anything cheaply (a Nixpkgs verification service checking upstream tarball consistency across time and source networks would be cool, but complicated, and still wouldn't be enough, in a sense), but maybe switching verification on is a cheap (small) net improvement.

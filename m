From: "sauyon" <sauyon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Help fix quodlibet! (Doesn't find icons)
Date: Mon, 15 Jul 2019 17:16:05 +0000
Message-ID: <61219.c511490373@nixpkgs.nixlore.dev>
In-Reply-To: <61219@nixpkgs.nixlore.dev>
References: <61219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61219#issuecomment-511490373
X-GitHub-Login: sauyon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect we should be wrapping the tests ~~with~~ a la `wrapGAppsHook` before running them.

Also, passing `--no-quality` sounds like a reasonable idea (I assume those are just code quality checks, which shouldn't be relevant for us).

I'm also getting a ton of deprecation warnings, which I hope will go away with 1.13.0.

EDIT: Also mentioning #53938, so this is easy to find.

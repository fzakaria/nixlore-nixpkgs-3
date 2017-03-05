From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix .sif saving inkscape
Date: Sun, 05 Mar 2017 10:05:04 +0000
Message-ID: <23494.r25142752@nixpkgs.nixlore.dev>
In-Reply-To: <23494@nixpkgs.nixlore.dev>
References: <23494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23494#pullrequestreview-25142752
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the PR.

On the mailing list I explained how this can be fixed. This is somewhat in the right direction, but actually mixing two solutions.

There are two solutions:
1. create a wrapper that adds the Python interpreter with `set PATH` and makes the modules available with `set PYTHONPATH`.
2. create an environment that has an interpreter with all modules in it and make it available with `set PATH`

The preferred solution is 2, because using `PYTHONPATH` occasionally causes issues. Furthermore, using `prefix PYTHONPATH` should absolutely not be done; there is an issue about that on this tracker.

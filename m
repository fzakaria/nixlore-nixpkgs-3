From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] poetry2nix: init at 1.1.0
Date: Tue, 31 Dec 2019 22:47:32 +0000
Message-ID: <76646.c570001476@nixpkgs.nixlore.dev>
In-Reply-To: <76646@nixpkgs.nixlore.dev>
References: <76646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76646#issuecomment-570001476
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lock files make it quick and easy to package exactly what upstream intended, however, that's not always good. For example, they pin patch versions which means distributing security updates becomes harder. 

While this is true there is nothing that says we need to use uptreams lock files, throwing away upstream's lock-file and running `poetry lock` is imho perfectly fine.
There is also the question of correctness, it's currently _really_ hard to ensure that bumping a python package does not cause breakage elsewhere, having per-application environments fixes that problem at it's root.

Another thing about this: There are _a lot_ of applications out there with complex dependency graphs that I will never package in nixpkgs without `poetry2nix`.
I'm simply not interested in spending time on packaging [pretix](https://github.com/pretix/pretix/blob/1d36ef3/src/setup.py#L90) or [pretalx](https://github.com/pretalx/pretalx/blob/86b3ad0/src/setup.py#L93) without proper automation.

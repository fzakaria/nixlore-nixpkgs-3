From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] sage: use proper overlays
Date: Thu, 19 Jul 2018 20:27:37 +0000
Message-ID: <43755.c406403794@nixpkgs.nixlore.dev>
In-Reply-To: <43755@nixpkgs.nixlore.dev>
References: <43755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43755#issuecomment-406403794
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Create a new package set that extends `pkgs` with a `callPackage` that looks into the current self when passing arguments to function calls:

Thanks for your explanation. The comments in `lib/fixed-points.nix` are pretty helpful too.

> No, we don't recurse into that attribute set so it won't show up in say `nix-env -q` or `nix search`. But, you can access the attributes.

That's perfect.

> [This](https://github.com/FRidh/nixpkgs/commit/5aa92b6c94b002b602299f55f48ad0e2f6b390ae) should do the trick, although I'm not sure whether that can go in as I expect it to take up some memory.

Okay, lets wait for @peti's answer.

That still doesn't quite build, but thats a different problem. We have to explicitly pass the nixpkgs version of pynac to sagelib again to keep it from using the python version. Then it works (without any rebuild even, proving that it is equivalent to my re-import overlay solution).

Should those overlaps in namespaces be considered an issue and fixed? They lead to pretty subtle bugs...

-----

Also apart from the "overlay" changes I see that you're splitting the python and non-python parts further apart. For example moving python package to its own file (making it necessary to `inherit` them again) and using `python.pkgs` instead of passing them as arguments like regular pkgs.

Are there reasons for this? Wouldn't it be nicer to treat python pkgs and "regular" pkgs as uniformly as possible?

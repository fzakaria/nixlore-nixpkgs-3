From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] letsencrypt: 0.1.0 -> 0.1.1-corrected
Date: Mon, 04 Jan 2016 02:58:30 +0000
Message-ID: <12123.c168569622@nixpkgs.nixlore.dev>
In-Reply-To: <12123@nixpkgs.nixlore.dev>
References: <12123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12123#issuecomment-168569622
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why `-corrected`?
1. It breaks `nix-env`'s horrible version parsing, which looks at the last hyphen in the name string.
2. We patch packages all the time to make them build properly. Doesn't seem worth putting that into the version modifier.

More broadly, this won't work with sandbox builds enabled. It also reduces the determinism of the build, and honestly the project shouldn't care what machine it's built on. Even more oddly, it's only pulling out the first component of the OS version, which has been 10 for the past 15 years and will likely stay that way for a while longer.

I'd just patch [le_util.py](https://github.com/letsencrypt/letsencrypt/blob/master/letsencrypt/le_util.py#L232-L237) to set `os_ver = "10";` and ignore `sw_vers` altogether. If we put it in the `stdenv`, we'd make it return a constant deterministic value anyway.

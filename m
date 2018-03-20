From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paraview needs numpy for Python Calculator filter
Date: Tue, 20 Mar 2018 09:19:06 +0000
Message-ID: <37118.c374527374@nixpkgs.nixlore.dev>
In-Reply-To: <37118@nixpkgs.nixlore.dev>
References: <37118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37118#issuecomment-374527374
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, I tried the above, but although I'm only seeing references to the `-env` path in the build logs, and even when looking inside the binaries with `ldd`, at runtime python still insists on using the non-`-env` path as its search path, so it still doesn't find the `numpy` module. Not sure what is going on there.

I also tried using just `python` as you suggested, but then I got a recursive definition `python = python.withPackages (ps: with ps; [ numpy ]);` and Nix freaked out. I probably misunderstood your suggestion.

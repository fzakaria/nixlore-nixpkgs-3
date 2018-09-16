From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patch-shebangs: respect cross compilation
Date: Sun, 16 Sep 2018 20:51:23 +0000
Message-ID: <43833.c421831244@nixpkgs.nixlore.dev>
In-Reply-To: <43833@nixpkgs.nixlore.dev>
References: <43833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43833#issuecomment-421831244
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I think it wouldn't even fix the original issue. It's difficult because in almost all cases you should be listing these things in either buildInputs or nativeBuildInputs. The bash case is weird though and needs to be handled in a special way. We can't easily put the target's bash in the stdenv because it hasn't been cross compiled correctly.

> So I'm not sure what this strict deps thing is but I'd rather it fail loudly if something fails a strictness check rather than quietly leaving the shebang alone, which is almost never what we want.

That's not how patch shebangs has worked in the past. Sometimes things wind up in outputs that you don't really want in your closure. For instance Git has a bunch of ```contrib``` scripts that use Perl and Python. As a result we get a huge closure even for a supposedly minimal version of Git. This is hard to fix because Git also needs Perl as a native build input.

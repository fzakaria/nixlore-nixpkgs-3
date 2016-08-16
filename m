From: "garbas" <garbas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] wrapPythonProgram: use site.addsitedir instead of PYTHONPATH
Date: Tue, 16 Aug 2016 09:42:29 +0000
Message-ID: <17749.c240055341@nixpkgs.nixlore.dev>
In-Reply-To: <17749@nixpkgs.nixlore.dev>
References: <17749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17749#issuecomment-240055341
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

for me this is a quick improvement over currently (for me) broken way how we handle python binaries. i got bitten by this bug many times and in all my projects i've been using `--set` instead of `--prefix` for exactly this reason.

this PR wont fix everything in python but it for sure will make python stuff more reproducible across machines.

i would like to merge this, but i would also like some comments on this subject from @domenkozar and @bennofs

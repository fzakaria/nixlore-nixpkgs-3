From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Fri, 03 Nov 2017 14:45:50 +0000
Message-ID: <31097.c341724007@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341724007
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c:

> Hm. And if you just run `asy -vv test.asy -offscreen`, does it work now?

It _kinda_ works. In a message earlier I reported that it works, but after I tried it again, I realized that it may take 1, 2 or event 5 attempts to succeed with the command `asy -vv test.asy -offscreen`.
Curiosly, _only if the command succeeds_ in creating `test.eps`, the message about freeglut pops up:

> freeglut  ERROR:  Function <glutDisplayFunc> called without first calling 'glutInit'`

If the the command fails, there is no message about freeglut.
This makes me think that maybe freeglut thing is not really a reason for `asy` failing to create output.

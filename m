From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wrapQtAppsHook: use `patchelf --print-interpreter` instead of `isELFExec`
Date: Wed, 11 Sep 2019 21:20:15 +0000
Message-ID: <68513.c530570651@nixpkgs.nixlore.dev>
In-Reply-To: <68513@nixpkgs.nixlore.dev>
References: <68513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68513#issuecomment-530570651
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Am I correct that scripts won't be patched then? I proposed to patch those as well in #65372.

Right, it doesn't wrap scripts, only ELFs. I didn't know about that PR before.

For me, this PR only fixes a regression introduced when the wrapQtAppsHook switched from using isELF to isELFExec, since at that time it stopped wrapping keepassc (and other PIEs).

From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] esniper: fix build on darwin
Date: Thu, 12 Sep 2013 10:49:28 +0000
Message-ID: <934.c24309448@nixpkgs.nixlore.dev>
In-Reply-To: <934@nixpkgs.nixlore.dev>
References: <934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/934#issuecomment-24309448
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch seems to fix _curl_ for use on Darwin, not so much esniper?

To be honest, I'm a little baffled by this change. It seems like curl doesn't honor the `-with-libssh2` configure flag the way it should?

I any case, this change should probably go into `stdenv-updates`, because curl is such a low-level package.

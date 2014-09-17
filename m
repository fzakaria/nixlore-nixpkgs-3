From: "madjar" <madjar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Upgraded glances package to v2.1, and packaged its dependencies.
Date: Wed, 17 Sep 2014 11:33:09 +0000
Message-ID: <4124.c55881233@nixpkgs.nixlore.dev>
In-Reply-To: <4124@nixpkgs.nixlore.dev>
References: <4124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4124#issuecomment-55881233
X-GitHub-Login: madjar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there

Just tested it, and it works for python 27, 33 and 34, but not for pypy.

Maybe you could add "disabled = isPyPy;" to the expression. Alternatively, you could extract glances from python-packages.nix to its own file, as it is not very useful to have it with more than one interpreter.

Also, it looks like 2.1.0 was just release (https://github.com/nicolargo/glances/releases/tag/v2.1), maybe you'd like to upgrade to that one ?
